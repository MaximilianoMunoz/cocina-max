# Flutter agrega este archivo solo al build de release (FlutterPlugin.kt).

# Los anuncios (play-services-ads) traen WorkManager 2.7 con Room 2.2.5, cuya
# regla solo conserva la clase de la base de datos. R8 en modo completo le
# quita el constructor vacío que Room usa por reflexión y la app se cerraba
# al abrir ("Failed to create an instance of androidx.work.impl.WorkDatabase").
-keep class * extends androidx.room.RoomDatabase { <init>(); }
