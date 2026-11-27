# 04 - Modelo de datos

## senaleticas/{id}
- id string
- codigoQR string
- nombre string
- descripcion string
- ubicacionTexto string
- estadoActual: Bueno | Regular | Malo
- fechaInstalacion Timestamp
- activa boolean

## inspecciones/{id}
- id string
- senaleticaId string
- tecnicoUid string
- tecnicoEmail string
- fechaHora Timestamp
- estadoConservacion: Bueno | Regular | Malo
- observacion string
- recomendacion string
- fotoPath string
- fotoUrl string

Relación por `senaleticaId`. Firestore se consulta filtrando el campo y se ordena por `fechaHora` en memoria para evitar requerir índice compuesto.
