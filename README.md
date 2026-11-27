# Laboratorio Final – ASP.NET Web Forms y MySQL

Este laboratorio consiste en el desarrollo de una aplicación web para la **gestión de usuarios**, utilizando ASP.NET Web Forms con C# y una base de datos MySQL. El programa permite registrar personas desde un formulario y administrar los registros a través de un listado con opciones para consultar, editar y anular.

El proyecto se desarrolló tomando como referencia el material **ASP Modificado**. Se utilizó una página maestra para mantener la misma navegación en las distintas páginas, Bootstrap para organizar el diseño y procedimientos almacenados en MySQL para trabajar con la información.

## 🩷 Objetivos del laboratorio

- Desarrollar una aplicación web con ASP.NET Web Forms y C#.
- Utilizar una página maestra para compartir el diseño y la navegación.
- Crear formularios y una tabla para administrar usuarios.
- Conectar el proyecto a una base de datos MySQL.
- Implementar las funciones de registrar, consultar, editar y anular usuarios.
- Comprobar las operaciones desde la página web y MySQL Workbench.

## 🩷 Descripción del proyecto

La aplicación está dividida en dos páginas principales. En **Index.aspx** se muestra la tabla de usuarios con las opciones del administrador y un botón para agregar nuevos registros. En **Crud.aspx** se encuentra el formulario donde se ingresan o consultan los datos de cada usuario.

El formulario trabaja con el **nombre**, **apellido** y **fecha de nacimiento**. Los botones permiten realizar las distintas operaciones dependiendo de la acción seleccionada desde el listado.

## 🩷 Diseño y navegación

Se utilizó **Site.Master** para tener una estructura común en las páginas del sistema, incluyendo el menú de navegación y el pie de página. También se aplicaron clases de **Bootstrap** para mejorar la presentación de los campos, los botones y la tabla de usuarios.

### Formulario de registro

En esta pantalla se ingresan los datos de una persona y se utiliza el botón **Registrar usuario** para guardar el registro en MySQL. El campo de fecha de nacimiento usa un selector de fecha.

![Formulario de registro de usuarios](imagenes/02-listado.png) 

### Listado de usuarios

La página principal utiliza un control **GridView** para mostrar los registros activos. Cada fila cuenta con botones para **Ver**, **Editar** y **Anular** el usuario seleccionado.

![Listado de usuarios registrados](imagenes/01-formulario.png)

## 🩷 Base de datos MySQL

Se creó la base de datos **`laboratorio_crud`**, con una tabla llamada **`usuarios`**. En ella se almacenan los datos personales y las fechas que permiten llevar un registro de las operaciones.

Los campos utilizados son `IdUsuario`, `Nombre`, `Apellido`, `FechaNacimiento`, `FechaDeInsercion`, `FechaModificacion` y `FechaEliminacion`.

Para realizar las operaciones se crearon los siguientes procedimientos almacenados:

| Procedimiento | Función |
| --- | --- |
| `sp_load` | Mostrar los usuarios activos. |
| `sp_read` | Consultar los datos de un usuario. |
| `sp_insert` | Registrar un nuevo usuario. |
| `sp_update` | Modificar los datos de un usuario. |
| `sp_delete` | Anular un usuario sin eliminarlo físicamente. |

### Conexión con la base de datos

La conexión se configura en el archivo **`Web.config`**, donde se indica el servidor, el puerto, el nombre de la base de datos y las credenciales de MySQL. Los archivos `Index.aspx.cs` y `Crud.aspx.cs` leen esta configuración para ejecutar los procedimientos almacenados utilizando **`MySql.Data`**.

De esta manera, la configuración de la conexión se mantiene en un solo archivo y no es necesario escribirla nuevamente en cada método.

## 🩷 Funcionalidades desarrolladas

### 1. Registrar usuario

Se ingresan el nombre, el apellido y la fecha de nacimiento en el formulario. Al presionar **Registrar usuario**, el programa valida los datos y utiliza `sp_insert` para guardar el registro.

### 2. Consultar usuarios

En el listado se cargan los usuarios activos mediante `sp_load`. La opción **Ver** permite consultar los datos del usuario seleccionado utilizando `sp_read`.

### 3. Editar usuario

La opción **Editar** abre el formulario con los datos del registro. Después de modificar la información, se utiliza `sp_update` para guardar los cambios en MySQL.

### 4. Anular usuario

La opción **Anular** muestra primero un mensaje de confirmación. Al aceptar, se ejecuta `sp_delete`, que guarda la fecha de eliminación en lugar de borrar el registro de la tabla.

Esto permite conservar la información en la base de datos, aunque el usuario deje de aparecer en el listado de registros activos.

![Confirmación para anular un usuario](imagenes/03-confirmacion.png)

Para comprobar en MySQL Workbench qué usuarios fueron anulados, se puede ejecutar:

```sql
USE laboratorio_crud;

-- Mostrar los usuarios anulados
SELECT IdUsuario, Nombre, Apellido, FechaEliminacion
FROM usuarios
WHERE FechaEliminacion IS NOT NULL;
```

### 5. Registro de fechas

La base de datos almacena la fecha en que se insertó el usuario, la fecha de su última modificación y, cuando corresponda, la fecha de anulación. Esto ayuda a identificar los cambios realizados en los registros.

## 🩷 Herramientas y tecnologías utilizadas

- Visual Studio 2026 Insiders.
- ASP.NET Web Forms y C#.
- .NET Framework 4.7.2.
- HTML5, CSS y Bootstrap.
- MySQL Server y MySQL Workbench.
- Paquete NuGet `MySql.Data` (en el proyecto se utilizó la versión 8.0.33).
- IIS Express para ejecutar el sitio localmente.

## 🩷 Estructura del proyecto

```text
CRUD_Laboratorio_Programado/
├── CRUD.slnx
├── BaseDeDatos_MySQL.sql
├── README.md
├── imagenes/
│   ├── 01-formulario.png
│   ├── 02-listado.png
│   └── 03-confirmacion.png
└── CRUD/
    ├── Site.Master
    ├── Web.config
    └── Pages/
        ├── Index.aspx
        ├── Index.aspx.cs
        ├── Crud.aspx
        └── Crud.aspx.cs
```

## 🩷 Cómo ejecutar el laboratorio

1. Descargar el repositorio y abrir **`CRUD.slnx`** desde Visual Studio.
2. Verificar que estén disponibles las herramientas de ASP.NET y el **.NET Framework 4.7.2**.
3. Abrir MySQL Workbench y ejecutar el archivo **`BaseDeDatos_MySQL.sql`** para crear la base de datos, la tabla y los procedimientos almacenados.
4. Abrir **`CRUD/Web.config`** y configurar la conexión `conexion` con los datos de MySQL de cada equipo. **No subir contraseñas reales a GitHub.**
5. Restaurar los paquetes NuGet. Si Visual Studio no reconoce `MySql.Data`, comprobar la referencia e intentar restaurarla.
6. Seleccionar **Build → Rebuild Solution** y ejecutar el proyecto con **IIS Express**.
7. Abrir el listado, registrar un usuario de prueba y comprobar las opciones **Ver**, **Editar** y **Anular**. Si se anula, consultar su `FechaEliminacion` en Workbench.

## 🩷 Pruebas realizadas

Durante las pruebas locales se logró abrir la aplicación, mostrar el formulario y visualizar registros en el listado de usuarios. También se comprobó la aparición del mensaje de confirmación al seleccionar **Anular**. La correcta persistencia de cada operación debe verificarse en MySQL según la configuración del equipo donde se ejecute.

## 🩷 Mejoras pendientes

- Revisar la codificación UTF-8 para que las tildes y los signos de interrogación se visualicen correctamente.
- Terminar de comprobar cada operación CRUD y los registros de auditoría con datos de prueba.
- Ajustar los textos de navegación para mantener nombres claros en todas las páginas.

## 🩷 Conclusión

Con este laboratorio se integraron el diseño de una aplicación web, la programación en C# y el uso de procedimientos almacenados en MySQL. Se preparó un sistema para registrar y administrar usuarios desde el navegador, manteniendo los registros anulados en la base de datos para conservar su información.

## 🩷 Última modificación del proyecto

**26/11/2026**
