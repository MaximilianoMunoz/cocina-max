// Uso: firebase emulators:exec --only database,firestore --project demo-cocina "node scripts/probar_reglas.js"
// Prueba las reglas de database.rules.json y firestore.rules en los emuladores
// (proyecto demo-cocina: nunca toca producción).
const PROYECTO = 'demo-cocina';
const RTDB = 'http://127.0.0.1:9000';
const NS = `ns=${PROYECTO}-default-rtdb`;
const FS = `http://127.0.0.1:8080/v1/projects/${PROYECTO}/databases/(default)/documents`;

const b64 = (o) => Buffer.from(JSON.stringify(o)).toString('base64url');
const token = (uid) =>
  `${b64({ alg: 'none', typ: 'JWT' })}.${b64({
    sub: uid, user_id: uid, aud: PROYECTO, iss: `https://securetoken.google.com/${PROYECTO}`,
    iat: Math.floor(Date.now() / 1000), exp: Math.floor(Date.now() / 1000) + 3600,
    auth_time: Math.floor(Date.now() / 1000), firebase: { sign_in_provider: 'anonymous', identities: {} },
  })}.`;

let fallas = 0;
async function rtdb(nombre, uid, metodo, ruta, cuerpo, esperado) {
  const auth = uid ? `&auth=${token(uid)}` : '';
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
  await firestore('B no borra el perfil de A', 'B', 'A', null, false);
  await firestore('A borra su perfil (borrar cuenta)', 'A', 'A', null, true);
}

(async () => {
  const reglas = require('fs').readFileSync(require('path').join(__dirname, '..', 'database.rules.json'), 'utf8');
  const r = await fetch(`${RTDB}/.settings/rules.json?${NS}`, { method: 'PUT', headers: { Authorization: 'Bearer owner' }, body: reglas });
  console.log('reglas cargadas:', r.status, (await r.text()).slice(0, 200));
  await salas();
  await perfiles();
  console.log(fallas === 0 ? '\nTodas las reglas se comportan como se espera.' : `\n${fallas} casos fallaron.`);
  process.exit(fallas === 0 ? 0 : 1);
})().catch((e) => { console.error(e); process.exit(1); });
