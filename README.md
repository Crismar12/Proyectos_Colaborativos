# 🚀 Integración Proyectos

Una plataforma moderna y robusta para la **gestión colaborativa de proyectos**, diseñada con **Spring Boot** y arquitectura web escalable. Permite a los usuarios crear, organizar y colaborar en proyectos con múltiples tecnologías.

---

## ✨ Características Principales

- 🔐 **Sistema de Autenticación Seguro** - Login y registro con encriptación BCrypt
- 👤 **Gestión de Perfiles** - Control de usuarios y roles
- 📋 **Creación de Proyectos** - Crea y administra tus proyectos fácilmente
- 🏷️ **Tecnologías Personalizables** - Etiqueta tus proyectos con las tecnologías utilizadas
- 👥 **Colaboración en Equipo** - Agrupa miembros a tus proyectos
- 🔍 **Búsqueda Avanzada** - Encuentra proyectos por palabras clave
- 📱 **Interfaz Responsive** - Diseño adaptable a todos los dispositivos
- 🗄️ **Base de Datos Robusta** - Esquema relacional bien estructurado con PostgreSQL

---

## 🛠️ Tecnologías Utilizadas

### Backend
- **Java 21** - Lenguaje de programación principal
- **Spring Boot 3.5.6** - Framework web moderno
- **Spring Security** - Autenticación y autorización
- **Spring Data JPA** - ORM para acceso a base de datos
- **Hibernate** - Mapeo objeto-relacional
- **Lombok** - Reducción de boilerplate

### Frontend
- **Thymeleaf** - Motor de plantillas
- **HTML5 / CSS3** - Maquetación y estilos
- **JavaScript** - Interactividad del lado del cliente

### Base de Datos
- **PostgreSQL** - Base de datos principal
- **H2 Database** - Base de datos en memoria para desarrollo y testing

### Herramientas
- **Maven** - Gestor de dependencias y compilación
- **Spring Boot DevTools** - Recarga en caliente durante desarrollo

---

## 📋 Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- **Java 21 JDK** o superior ([Descargar](https://www.oracle.com/java/technologies/downloads/#java21))
- **Maven 3.8.1** o superior ([Descargar](https://maven.apache.org/download.cgi))
- **PostgreSQL 12** o superior ([Descargar](https://www.postgresql.org/download/)) - *Opcional para desarrollo inicial*
- **Git** ([Descargar](https://git-scm.com/))

### Verificar Instalación

```bash
# Verificar Java
java -version

# Verificar Maven
mvn -version
```

---

## 🚀 Instalación y Configuración

### 1. Clonar el Repositorio

```bash
git clone https://github.com/tuusuario/integracion-proyectos.git
cd integracion-proyectos
```

### 2. Configurar Variables de Entorno (Opcional)

Para usar PostgreSQL en lugar de H2, crea un archivo `.env` en la raíz del proyecto:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=integracionproyectos
DB_USER=postgres
DB_PASSWORD=tu_contraseña
```

Luego descomenta las líneas de PostgreSQL en `src/main/resources/application.properties`.

### 3. Compilar el Proyecto

```bash
mvn clean install
```

### 4. Ejecutar la Aplicación

```bash
mvn spring-boot:run
```

La aplicación estará disponible en: **http://localhost:8080**

---

## 📖 Uso de la Aplicación

### 1. Registro e Inicio de Sesión

1. Accede a `http://localhost:8080/login`
2. Haz clic en "Crear una cuenta" para registrarte
3. Completa el formulario con nombre, email y contraseña
4. Inicia sesión con tus credenciales

### 2. Crear un Proyecto

1. Desde el menú principal, selecciona "Crear Proyecto"
2. Completa los detalles:
   - Título del proyecto
   - Descripción
   - Estado (En desarrollo, Completado, etc.)
   - Duración estimada
   - Imagen de portada
   - Selecciona las tecnologías utilizadas

### 3. Gestionar Proyectos

- **Ver mis proyectos**: Accede a "Mis Proyectos" para ver todos tus proyectos
- **Ver detalles**: Haz clic en un proyecto para ver información completa
- **Buscar proyectos**: Usa la barra de búsqueda para encontrar proyectos específicos
- **Agregar miembros**: Invita a otros usuarios a colaborar en tus proyectos

---

## 🏗️ Estructura del Proyecto

```
integracion-proyectos/
├── src/
│   ├── main/
│   │   ├── java/com/marcoswebproyectos/spring/integracionproyectos/
│   │   │   ├── config/              # Configuración de la aplicación
│   │   │   ├── controller/          # Controladores MVC y API REST
│   │   │   ├── model/               # Entidades JPA
│   │   │   ├── repository/          # Interfaces de acceso a datos
│   │   │   ├── security/            # Configuración de seguridad
│   │   │   ├── service/             # Lógica de negocio
│   │   │   └── IntegracionproyectosApplication.java
│   │   └── resources/
│   │       ├── application.properties      # Configuración principal
│   │       ├── application.yml             # Configuración alternativa
│   │       ├── static/                     # CSS, JS, imágenes
│   │       └── templates/                  # Vistas Thymeleaf
│   └── test/                        # Tests unitarios e integración
├── pom.xml                          # Configuración Maven
├── schema.sql                       # Script de base de datos
└── README.md                        # Este archivo
```

---

## 🔐 Sistema de Autenticación

La aplicación implementa un sistema de autenticación robusto con **Spring Security**:

### Componentes Principales

1. **SecurityConfig.java** - Configura reglas de acceso y encriptación BCrypt
2. **CustomUserDetailsService.java** - Carga usuarios desde la base de datos
3. **AuthController.java** - Maneja login y registro
4. **Usuario.java** - Entidad con roles y permisos

### Flujo de Autenticación

```
Usuario → Formulario Login → Spring Security 
→ CustomUserDetailsService → Base de Datos 
→ Validación Contraseña (BCrypt) → Sesión
```

## 🔌 API REST Endpoints

La aplicación proporciona endpoints REST para integración con aplicaciones externas:

### Proyectos

```
GET    /api/proyectos              # Listar todos los proyectos
GET    /api/proyectos/{id}         # Obtener detalle de proyecto
POST   /api/proyectos              # Crear nuevo proyecto
PUT    /api/proyectos/{id}         # Actualizar proyecto
DELETE /api/proyectos/{id}         # Eliminar proyecto
GET    /api/proyectos/search       # Buscar proyectos
```

### Usuarios

```
GET    /api/usuarios/{id}          # Obtener perfil de usuario
GET    /api/usuarios/{id}/proyectos # Listar proyectos del usuario
```

### Tecnologías

```
GET    /api/tecnologias            # Listar todas las tecnologías
POST   /api/tecnologias            # Crear nueva tecnología
```

---

## 🗄️ Esquema de Base de Datos

### Tablas Principales

- **usuarios** - Información de usuarios del sistema
- **proyectos** - Proyectos creados
- **tecnologias** - Tecnologías disponibles
- **miembros_proyecto** - Relación de usuarios en proyectos
- **proyectos_tecnologia** - Relación de tecnologías en proyectos

Para ver el esquema completo, consulta [schema.sql](schema.sql).

---

## 🧪 Testing

### Ejecutar Tests

```bash
# Tests unitarios
mvn test

# Tests con cobertura
mvn test jacoco:report
```

### Archivos de Test

```
src/test/java/com/marcoswebproyectos/spring/integracionproyectos/
└── IntegracionproyectosApplicationTests.java
```

---

## 📦 Construcción para Producción

### Generar JAR Ejecutable

```bash
mvn clean package
```

El archivo JAR se encontrará en `target/integracionproyectos-0.0.1-SNAPSHOT.jar`

### Ejecutar JAR

```bash
java -jar target/integracionproyectos-0.0.1-SNAPSHOT.jar
```

---

## 🔧 Configuración Avanzada

### Variables de Entorno

```properties
# Base de Datos
DB_HOST=localhost
DB_PORT=5432
DB_NAME=integracionproyectos
DB_USER=postgres
DB_PASSWORD=contraseña

# Aplicación
SERVER_PORT=8080
SPRING_PROFILES_ACTIVE=production
```

### Perfiles de Ejecución

```bash
# Desarrollo (H2 en memoria)
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=dev"

# Producción (PostgreSQL)
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=prod"
```

---

## 🐛 Solución de Problemas

### Problema: Puerto 8080 ya está en uso

```bash
# Cambiar puerto en application.properties
server.port=8081
```

### Problema: Error de conexión a PostgreSQL

1. Verifica que PostgreSQL esté ejecutándose
2. Comprueba las credenciales en `.env`
3. Usa H2 temporalmente comentando PostgreSQL en `application.properties`

### Problema: Error de compilación Java

Asegúrate de tener Java 21:

```bash
java -version
# Debe mostrar "java 21.x.x"
```

---

## 📚 Documentación Adicional

- [Sistema de Autenticación](EXPLICACION_AUTENTICACION.md)
- [Esquema de Base de Datos](schema.sql)
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Security Guide](https://spring.io/guides/gs/securing-web/)

---

## 🤝 Contribución

Las contribuciones son bienvenidas. Para contribuir:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

---

## 👨‍💻 Autor

**Tu Nombre**  
📧 Email: printza9.08@gmail.com
🔗 GitHub: [@Crismar12](https://github.com/Crismar12)  

---


## 🙏 Agradecimientos

- Agradecimientos especiales a Spring Boot por este increíble framework
- A la comunidad de desarrolladores por el soporte continuo
- A mi institución educativa por la oportunidad de desarrollar este proyecto

---

<div align="center">

**⭐ Si este proyecto te fue útil, no olvides dejar una estrella en GitHub ⭐**

Hecho con ❤️ por Francis

</div>
