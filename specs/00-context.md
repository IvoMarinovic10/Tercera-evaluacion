# 00 - Contexto

## Problema
Los registros manuales de inspección pueden quedar dispersos entre formularios y fotografías.

## Objetivo
Desarrollar una aplicación Android para que técnicos autenticados consulten señaléticas, las identifiquen por QR y registren inspecciones con fotografía persistida en Firebase.

## Usuarios
- Técnico de terreno: inicia sesión, consulta activos, escanea QR y registra inspecciones.
- Evaluador: valida autenticación, persistencia, cámara, QR, calidad y release.

## Alcance
RF-28, RF-29, RF-30, RF-31, RF-32, RF-33, RF-34, RF-35, RF-37, RF-43 y RF-45.

## Exclusiones
RF-38 operación offline, RF-39 sincronización, RF-40 estado de sincronización, RF-41/RF-42 generación o descarga de QR y RF-46 reemplazo/desactivación de QR.

## Restricciones y supuestos
- Android, Flutter/Dart y Firebase.
- QR externo con contenido igual al identificador de la señalética.
- Un técnico requiere cuenta Firebase Authentication.
- No se almacenan datos personales reales en el QR.
