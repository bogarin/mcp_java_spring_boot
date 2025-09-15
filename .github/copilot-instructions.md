# Copilot Instructions for MCP Project

## Arquitectura General
- Proyecto Java Spring Boot ubicado en `src/main/java/com/itm/mcp/`.
- El punto de entrada es `McpApplication.java`.
- El dominio principal es la gestión de notas, con lógica en el paquete `note/`.
- Los recursos de configuración están en `src/main/resources/`.
- Pruebas en `src/test/java/com/itm/mcp/`.

## Componentes Clave
- `Note.java`: Entidad principal de nota.
- `NoteRepository.java`: Acceso a datos (probablemente Spring Data JPA).
- `NoteTools.java`: Lógica de negocio y utilidades para notas.
- `McpApplication.java`: Configuración y arranque de la aplicación.

## Flujos y Comandos de Desarrollo
- Compilar: `./mvnw clean package`
- Ejecutar: `./mvnw spring-boot:run` o usar el archivo `docker-compose.yml` si hay dependencias externas.
- Pruebas: `./mvnw test` o ejecutar scripts en `scripts/` para pruebas específicas (`test-mcp-init.sh`, etc).
- Configuración: Variables y endpoints en `application.properties`.

## Convenciones y Patrones
- Uso de Java 21 (verifica compatibilidad en scripts y configuración).
- Estructura estándar de Spring Boot, pero los endpoints pueden estar bajo `/sse` (ver configuración en `.vscode/mcp.json`).
- Los scripts de shell en `scripts/` automatizan pruebas y despliegues.
- Los endpoints y lógica de negocio suelen estar en clases con sufijo `Tools` o `Repository`.

## Integraciones y Dependencias
- Puede usar Docker para dependencias externas (ver `docker-compose.yml`).
- El servidor expone endpoints HTTP, configurados para usarse con herramientas externas (ver `.vscode/mcp.json`).

## Ejemplo de flujo de consulta de notas
- Para consultar todas las notas, busca el endpoint correspondiente en los controladores bajo `note/`.
- Ejemplo de petición: `GET http://localhost:8080/sse/notes` (ajusta según implementación real).

## Archivos Clave
- `pom.xml`: Dependencias y configuración de build.
- `.vscode/mcp.json`: Configuración de servidores MCP para desarrollo.
- `scripts/`: Automatización de pruebas y despliegue.

---

Actualiza este archivo si cambian los flujos, endpoints o convenciones. Si tienes dudas sobre endpoints o lógica, revisa las clases en `src/main/java/com/itm/mcp/note/`.
