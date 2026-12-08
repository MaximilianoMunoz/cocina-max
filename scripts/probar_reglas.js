// Uso: firebase emulators:exec --only database,firestore --project demo-cocina "node scripts/probar_reglas.js"
// Prueba las reglas de database.rules.json y firestore.rules en los emuladores
// (proyecto demo-cocina: nunca toca producción).
const PROYECTO = 'demo-cocina';
const RTDB = 'http://127.0.0.1:9000';
const NS = `ns=${PROYECTO}-default-rtdb`;
const FS = `http://127.0.0.1:8080/v1/projects/${PROYECTO}/databases/(default)/documents`;

const b64 = (o) => Buffer.from(JSON.stringify(o)).toString('base64url');
const token = (uid, proveedor = 'anonymous') =>
  `${b64({ alg: 'none', typ: 'JWT' })}.${b64({
    sub: uid, user_id: uid, aud: PROYECTO, iss: `https://securetoken.google.com/${PROYECTO}`,
    iat: Math.floor(Date.now() / 1000), exp: Math.floor(Date.now() / 1000) + 3600,
    auth_time: Math.floor(Date.now() / 1000), firebase: { sign_in_provider: proveedor, identities: {} },
  })}.`;

let fallas = 0;
async function rtdb(nombre, uid, metodo, ruta, cuerpo, esperado, proveedor) {
  const auth = uid ? `&auth=${token(uid, proveedor)}` : '';
  const r = await fetch(`${RTDB}/${ruta}.json?${NS}${auth}`, {
    method: metodo, body: cuerpo === undefined ? undefined : JSON.stringify(cuerpo),
  });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [rtdb] ${nombre} → ${ok ? 'permitido' : 'negado'}${bien ? '' : ' ' + (await r.text())}`);
}

const jugador = (uid, numero) => ({
  uid, nombre: uid === 'A' ? 'Max' : 'Lupita', numero, listo: false, conectado: true,
  apariencia: { piel: 4290000000, pelo: 'corto' },
});

async function salas() {
  const sala = {
    codigo: 'ABC23', anfitrion: 'A', modo: 'coop', nivelId: 'centro-1', semilla: 0,
    estado: 'esperando', jugadores: { A: jugador('A', 1) }, creada: { '.sv': 'timestamp' },
  };
  await rtdb('sin sesión no se lee', null, 'GET', 'salas/ABC23', undefined, false);
  await rtdb('B no crea una sala a nombre de A', 'B', 'PUT', 'salas/ABC23', sala, false);
  await rtdb('A crea su sala', 'A', 'PUT', 'salas/ABC23', sala, true);
  await rtdb('B lee la sala', 'B', 'GET', 'salas/ABC23', undefined, true);
  await rtdb('B no sobrescribe la sala', 'B', 'PUT', 'salas/ABC23', { ...sala, anfitrion: 'B' }, false);
  await rtdb('código con formato inválido', 'A', 'PUT', 'salas/abc', { ...sala, codigo: 'abc' }, false);
  await rtdb('B se une', 'B', 'PUT', 'salas/ABC23/jugadores/B', jugador('B', 2), true);
  await rtdb('B no toca el lugar de A', 'B', 'PUT', 'salas/ABC23/jugadores/A/listo', true, false);
  await rtdb('B se pone listo', 'B', 'PUT', 'salas/ABC23/jugadores/B/listo', true, true);
  await rtdb('B marca conectado', 'B', 'PUT', 'salas/ABC23/jugadores/B/conectado', false, true);
  await rtdb('B no cambia el modo', 'B', 'PATCH', 'salas/ABC23', { modo: 'versus' }, false);
  await rtdb('A configura', 'A', 'PATCH', 'salas/ABC23', { modo: 'versus', nivelId: 'centro-2' }, true);
  await rtdb('modo inválido', 'A', 'PATCH', 'salas/ABC23', { modo: 'otro' }, false);
  await rtdb('B no empieza', 'B', 'PATCH', 'salas/ABC23', { estado: 'jugando' }, false);
  await rtdb('A empieza', 'A', 'PATCH', 'salas/ABC23', {
    semilla: 12345, estado: 'jugando', marcadores: null, emotes: null, partida: null, toques: null,
  }, true);
  await rtdb('C no entra a una partida empezada', 'C', 'PUT', 'salas/ABC23/jugadores/C', jugador('C', 2), false);
  await rtdb('A publica la partida', 'A', 'PUT', 'salas/ABC23/partida', JSON.stringify({ monedas: 10 }), true);
  await rtdb('B no publica la partida', 'B', 'PUT', 'salas/ABC23/partida', '"x"', false);
  await rtdb('B manda un toque', 'B', 'POST', 'salas/ABC23/toques', JSON.stringify({ runtimeType: 'basura' }), true);
  await rtdb('C (fuera de la sala) no manda toques', 'C', 'POST', 'salas/ABC23/toques', '"x"', false);
  await rtdb('B publica su marcador', 'B', 'PUT', 'salas/ABC23/marcadores/B',
    { monedas: 40, clientes: 2, comboMaximo: 1, strikes: 0, terminado: false }, true);
  await rtdb('B no publica el marcador de A', 'B', 'PUT', 'salas/ABC23/marcadores/A', { monedas: 0, clientes: 0 }, false);
  await rtdb('B manda un emote', 'B', 'PUT', 'salas/ABC23/emotes/B', { emote: 'fuego', momento: { '.sv': 'timestamp' } }, true);
  await rtdb('A borra los toques ya aplicados', 'A', 'DELETE', 'salas/ABC23/toques', undefined, true);
  await rtdb('A pide revancha', 'A', 'PATCH', 'salas/ABC23', {
    estado: 'esperando', 'jugadores/A/listo': false, 'jugadores/B/listo': false,
  }, true);
  await rtdb('campo desconocido', 'A', 'PUT', 'salas/ABC23/hack', 1, false);
  await rtdb('B sale', 'B', 'DELETE', 'salas/ABC23/jugadores/B', undefined, true);
  await rtdb('B no borra la sala', 'B', 'DELETE', 'salas/ABC23', undefined, false);
  await rtdb('A cierra la sala', 'A', 'DELETE', 'salas/ABC23', undefined, true);
  await rtdb('no quedan salas fantasma', 'B', 'PUT', 'salas/ABC23/jugadores/B/conectado', false, false);
}

const valor = (v) =>
  typeof v === 'string' ? { stringValue: v }
  : typeof v === 'boolean' ? { booleanValue: v }
  : Number.isInteger(v) ? { integerValue: String(v) }
  : typeof v === 'number' ? { doubleValue: v }
  : Array.isArray(v) ? { arrayValue: { values: v.map(valor) } }
  : { mapValue: { fields: Object.fromEntries(Object.entries(v).map(([k, x]) => [k, valor(x)])) } };

async function firestore(nombre, uid, docUid, datos, esperado, conHora = true) {
  const headers = { 'Content-Type': 'application/json', ...(uid ? { Authorization: `Bearer ${token(uid)}` } : {}) };
  const nombreDoc = `projects/${PROYECTO}/databases/(default)/documents/perfiles/${docUid}`;
  const write = datos === null
    ? { delete: nombreDoc }
    : {
        update: { name: nombreDoc, fields: Object.fromEntries(Object.entries(datos).map(([k, x]) => [k, valor(x)])) },
        ...(conHora ? { updateTransforms: [{ fieldPath: 'actualizado', setToServerValue: 'REQUEST_TIME' }] } : {}),
      };
  const r = await fetch(`${FS}:commit`, { method: 'POST', headers, body: JSON.stringify({ writes: [write] }) });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [firestore] ${nombre} → ${ok ? 'permitido' : 'negado'}${bien ? '' : ' ' + (await r.text()).slice(0, 300)}`);
}

async function leer(nombre, uid, docUid, esperado) {
  const r = await fetch(`${FS}/perfiles/${docUid}`, { headers: uid ? { Authorization: `Bearer ${token(uid)}` } : {} });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [firestore] ${nombre} → ${ok ? 'permitido' : 'negado'}`);
}

// Escribe un documento cualquiera (ruta relativa a documents/).
async function escribir(nombre, uid, ruta, datos, esperado, { hora = null, proveedor = 'google.com', mascara = null } = {}) {
  const headers = { 'Content-Type': 'application/json', ...(uid ? { Authorization: `Bearer ${token(uid, proveedor)}` } : {}) };
  const nombreDoc = `projects/${PROYECTO}/databases/(default)/documents/${ruta}`;
  const write = datos === null
    ? { delete: nombreDoc }
    : {
        update: { name: nombreDoc, fields: Object.fromEntries(Object.entries(datos).map(([k, x]) => [k, valor(x)])) },
        ...(mascara ? { updateMask: { fieldPaths: mascara } } : {}),
        ...(hora ? { updateTransforms: [{ fieldPath: hora, setToServerValue: 'REQUEST_TIME' }] } : {}),
      };
  const r = await fetch(`${FS}:commit`, { method: 'POST', headers, body: JSON.stringify({ writes: [write] }) });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [firestore] ${nombre} → ${ok ? 'permitido' : 'negado'}${bien ? '' : ' ' + (await r.text()).slice(0, 300)}`);
}

async function leerDoc(nombre, uid, ruta, esperado) {
  const r = await fetch(`${FS}/${ruta}`, { headers: uid ? { Authorization: `Bearer ${token(uid, 'google.com')}` } : {} });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [firestore] ${nombre} → ${ok ? 'permitido' : 'negado'}`);
}

async function misAmistades(nombre, uid, esperado) {
  const r = await fetch(`${FS}:runQuery`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${token(uid, 'google.com')}` },
    body: JSON.stringify({ structuredQuery: {
      from: [{ collectionId: 'amistades' }],
      where: { fieldFilter: { field: { fieldPath: 'uids' }, op: 'ARRAY_CONTAINS', value: { stringValue: uid } } },
    } }),
  });
  const ok = r.status === 200;
  const bien = ok === esperado;
  if (!bien) fallas++;
  console.log(`${bien ? '✓' : '✗'} [firestore] ${nombre} → ${ok ? 'permitido' : 'negado'}${bien ? '' : ' ' + (await r.text()).slice(0, 300)}`);
}

async function amigos() {
  const publico = {
    uid: 'A', nombre: 'Max', nivel: 7, chef: { pelo: 'corto' },
    truck: { nombre: 'Tacos Max', pintura: 'jitomate' }, menus: ['hamburguesas'], codigo: 'MAX-1234',
  };
  await escribir('A publica su perfil público', 'A', 'publicos/A', publico, true, { hora: 'actualizado' });
  await escribir('un invitado no publica', 'A', 'publicos/A', publico, false, { hora: 'actualizado', proveedor: 'anonymous' });
  await escribir('B no publica por A', 'B', 'publicos/A', publico, false, { hora: 'actualizado' });
  await escribir('nombre del truck muy largo', 'A', 'publicos/A',
    { ...publico, truck: { nombre: 'x'.repeat(21) } }, false, { hora: 'actualizado' });
  await escribir('campo de más en el público', 'A', 'publicos/A', { ...publico, monedas: 1 }, false, { hora: 'actualizado' });
  await leerDoc('B lee el perfil público de A', 'B', 'publicos/A', true);
  await leerDoc('sin sesión no se lee', null, 'publicos/A', false);

  await escribir('A aparta su código', 'A', 'codigos/MAX-1234', { uid: 'A' }, true);
  await escribir('B no se queda con el código de A', 'B', 'codigos/MAX-1234', { uid: 'B' }, false);
  await escribir('B no aparta un código a nombre de A', 'B', 'codigos/LUP-1111', { uid: 'A' }, false);
  await escribir('código con formato inválido', 'B', 'codigos/hola', { uid: 'B' }, false);
  await leerDoc('B busca el código', 'B', 'codigos/MAX-1234', true);

  const solicitud = { uids: ['A', 'B'], de: 'A', aceptada: false };
  await escribir('id que no es de los dos', 'A', 'amistades/A_C', solicitud, false);
  await escribir('no se crea ya aceptada', 'A', 'amistades/A_B', { ...solicitud, aceptada: true }, false);
  await escribir('C no pide por A', 'C', 'amistades/A_B', solicitud, false);
  await escribir('A le pide amistad a B', 'A', 'amistades/A_B', solicitud, true);
  await escribir('A no se acepta solo', 'A', 'amistades/A_B', { aceptada: true }, false, { mascara: ['aceptada'] });
  await escribir('B no cambia quién la pidió', 'B', 'amistades/A_B', { de: 'B' }, false, { mascara: ['de'] });
  await escribir('B acepta', 'B', 'amistades/A_B', { aceptada: true }, true, { mascara: ['aceptada'] });
  await leerDoc('A lee la amistad', 'A', 'amistades/A_B', true);
  await leerDoc('C no lee la amistad', 'C', 'amistades/A_B', false);
  await misAmistades('B lista sus amistades', 'B', true);

  await escribir('B le da like al truck de A', 'B', 'likes/A/de/B', {}, true, { hora: 't' });
  await escribir('B otra vez (no suma)', 'B', 'likes/A/de/B', {}, true, { hora: 't' });
  await escribir('B no da like por C', 'B', 'likes/A/de/C', {}, false, { hora: 't' });
  await escribir('A no se da like solo', 'A', 'likes/A/de/A', {}, false, { hora: 't' });
  await leerDoc('cualquiera cuenta likes', 'C', 'likes/A/de/B', true);

  await escribir('B reporta a A', 'B', 'reportes/r1', { de: 'B', para: 'A', motivo: 'Nombre ofensivo' }, true, { hora: 't' });
  await escribir('B no reporta a nombre de C', 'B', 'reportes/r2', { de: 'C', para: 'A', motivo: 'x' }, false, { hora: 't' });
  await leerDoc('nadie lee los reportes', 'B', 'reportes/r1', false);

  await escribir('C no borra la amistad', 'C', 'amistades/A_B', null, false);
  await escribir('A quita a B', 'A', 'amistades/A_B', null, true);
}

async function presencia() {
  await rtdb('A se pone en línea', 'A', 'PUT', 'presencia/A', { en: true, j: 'centro-1', t: { '.sv': 'timestamp' } }, true);
  await rtdb('B no pone en línea a A', 'B', 'PUT', 'presencia/A', { en: true, t: 1 }, false);
  await rtdb('campo de más en presencia', 'A', 'PUT', 'presencia/A', { en: true, t: 1, x: 1 }, false);
  await rtdb('B ve si A está en línea', 'B', 'GET', 'presencia/A', undefined, true);
  const inv = { nombre: 'Max', sala: 'ABC23', t: { '.sv': 'timestamp' } };
  await rtdb('A invita a B', 'A', 'PUT', 'invitaciones/B/A', inv, true, 'google.com');
  await rtdb('un invitado no invita', 'C', 'PUT', 'invitaciones/B/C', inv, false);
  await rtdb('A no invita a nombre de C', 'A', 'PUT', 'invitaciones/B/C', inv, false, 'google.com');
  await rtdb('sala inválida', 'A', 'PUT', 'invitaciones/B/A', { ...inv, sala: 'X' }, false, 'google.com');
  await rtdb('A no lee las invitaciones de B', 'A', 'GET', 'invitaciones/B', undefined, false);
  await rtdb('B lee sus invitaciones', 'B', 'GET', 'invitaciones/B', undefined, true);
  await rtdb('B no cambia la invitación', 'B', 'PUT', 'invitaciones/B/A', { ...inv, sala: 'ZZZ99' }, false);
  await rtdb('B la borra', 'B', 'DELETE', 'invitaciones/B/A', undefined, true);
}

async function perfiles() {
  const perfil = {
    uid: 'A', nombre: 'Max', apariencia: { piel: 4290000000, pelo: 'corto' }, monedas: 300, xp: 0,
    estrellas: {}, mejoras: {}, powerUps: { congelarPaciencia: 1, coccionInstantanea: 1 },
    partidasJugadas: 0, recordRapida: 0, ajustes: { vibracion: true }, chefCreado: false,
  };
  await firestore('A guarda su perfil', 'A', 'A', perfil, true);
  await leer('A lee su perfil', 'A', 'A', true);
  await leer('B no lee el perfil de A', 'B', 'A', false);
  await firestore('B no escribe el perfil de A', 'B', 'A', perfil, false);
  await firestore('uid que no coincide', 'A', 'A', { ...perfil, uid: 'B' }, false);
  await firestore('monedas negativas', 'A', 'A', { ...perfil, monedas: -5 }, false);
  await firestore('campo de más', 'A', 'A', { ...perfil, admin: true }, false);
  await firestore('sin hora del servidor', 'A', 'A', perfil, false, false);
  await firestore('A actualiza tras una partida', 'A', 'A', { ...perfil, monedas: 420, xp: 60, estrellas: { 'centro-1': 2 }, partidasJugadas: 1 }, true);
  await firestore('A compra equipo con chiles', 'A', 'A', { ...perfil, equipo: { plancha: 1 }, chiles: 4 }, true);
  await firestore('chiles negativos', 'A', 'A', { ...perfil, equipo: {}, chiles: -1 }, false);
  await firestore('A compra un menú y arregla su truck', 'A', 'A', {
    ...perfil, menus: ['hamburguesas', 'hotDogs'], pruebas: ['tacos'],
    truck: { nombre: 'Tacos Max', pintura: 'jitomate', adornos: { techo: 'papel' } },
    cosmeticos: ['pintura:jitomate'], sinAnuncios: false, anunciosHoy: { dia: 20261208, monedas: 1 },
  }, true);
  await firestore('sinAnuncios que no es bool', 'A', 'A', { ...perfil, sinAnuncios: 'si' }, false);
  await firestore('B no borra el perfil de A', 'B', 'A', null, false);
  await firestore('A borra su perfil (borrar cuenta)', 'A', 'A', null, true);
}

(async () => {
  const reglas = require('fs').readFileSync(require('path').join(__dirname, '..', 'database.rules.json'), 'utf8');
  const r = await fetch(`${RTDB}/.settings/rules.json?${NS}`, { method: 'PUT', headers: { Authorization: 'Bearer owner' }, body: reglas });
  console.log('reglas cargadas:', r.status, (await r.text()).slice(0, 200));
  await salas();
  await presencia();
  await perfiles();
  await amigos();
  console.log(fallas === 0 ? '\nTodas las reglas se comportan como se espera.' : `\n${fallas} casos fallaron.`);
  process.exit(fallas === 0 ? 0 : 1);
})().catch((e) => { console.error(e); process.exit(1); });
