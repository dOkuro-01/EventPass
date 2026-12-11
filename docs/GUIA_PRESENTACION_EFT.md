# Guía de evidencia para la presentación EFT

La pauta evalúa un video individual de 5 a 15 minutos. Usa esta lista para ordenar la demostración y registra respuestas reales desde Postman, el pipeline y AWS. Explica los motivos técnicos con tus propias palabras; la reflexión individual debe ser escrita por cada estudiante sin apoyo de IA, según las instrucciones de la evaluación.

## Secuencia de demostración

| Tiempo sugerido | Evidencia | Indicadores |
| --- | --- | --- |
| 0:00–0:30 | Presenta EventPass y recorre el diagrama general: clientes, API Gateway, servicios Spring Boot, persistencia, SQS, Lambda y CloudWatch. | IE1, IE2, IE19 |
| 0:30–1:30 | Muestra un endpoint REST de lectura y una operación de escritura. En Postman enseña una respuesta correcta y una petición inválida o un recurso inexistente con su código HTTP. | IE4, IE5 |
| 1:30–2:15 | En el microservicio Eventos, muestra capas `controller`, `service`, `repository`, `model`, la entidad `Evento`, su relación `ReservaAforo`, y configuración/dependencias JPA en `pom.xml`. | IE3, IE6, IE8 |
| 2:15–2:45 | Ejecuta `mvnw.cmd -B verify` dentro de un módulo y muestra el JAR en `target/`. Para el resto, usa Actions como evidencia del build y tests de los seis módulos. | IE9 |
| 2:45–3:20 | Revisa un Dockerfile multi-etapa, usuario no-root y `.dockerignore`; muestra el estado de las imágenes/servicios. | IE11 |
| 3:20–4:00 | Explica `deploy/swarm-stack.yml`, la red overlay y el volumen de MySQL. En el manager muestra `docker node ls` y `docker stack services eventpass`; identifica qué nodo es manager y cuál worker. | IE12, IE16 |
| 4:00–4:35 | Escala el API Gateway de una a tres réplicas, muestra las tareas con `docker service ps eventpass_api-gateway`, prueba `/api/eventos` y vuelve a una réplica. | IE17 |
| 4:35–5:20 | En GitHub Actions enseña los jobs CI, SAM y Swarm del último run exitoso; muestra el despliegue y la ruta de salud funcional en AWS. | IE13, IE14, IE15 |
| 5:20–6:20 | Crea o envía un mensaje de prueba a SQS; muestra la función Lambda, el trigger de la cola y el mismo `messageId`/`pruebaId` en CloudWatch. | IE18 |
| 6:20–6:40 | Resume qué se demostró y cierra la grabación. No leas esta tabla como una reflexión personal. | IE19, IE20 |

## Comandos de apoyo

Desde una carpeta de microservicio en Windows:

```powershell
.\mvnw.cmd -B verify
```

En el manager de Docker Swarm:

```bash
sudo docker node ls
sudo docker stack services eventpass
sudo docker service ps eventpass_api-gateway
sudo bash deploy/swarm-scale-demo.sh api-gateway 1
sudo bash deploy/swarm-scale-demo.sh api-gateway 3
sudo bash deploy/swarm-scale-demo.sh api-gateway 1
```

No muestres contraseñas, tokens, archivos `.env`, tokens de unión de Swarm ni claves privadas. Habla con tu voz y comprueba el audio antes de entregar el MP4.
