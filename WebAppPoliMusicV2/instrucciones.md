# Instrucciones de Desarrollo: Módulo Song - WebAppPoliMusicV2 (.NET Framework 2.0)

## 1. Contexto del Proyecto y Restricciones Técnicas Estrictas
Estás trabajando sobre una solución existente en Visual Studio de tipo **Aplicación Web ASP.NET (.NET Framework)** llamada **`WebAppPoliMusicV2`**, la cual ya cuenta con su estructura de carpetas y capas configurada.

### Reglas Inquebrantables de Compatibilidad (.NET Framework 2.0):
* **Versión del Framework:** Todo el código C# debe ser 100% compatible con **.NET Framework 2.0** y C# 2.0.
* **Prohibiciones de Sintaxis Moderna:**
  * **NO** utilizar `LINQ` (`System.Linq` no existe en .NET 2.0).
  * **NO** utilizar programación asíncrona (`async` / `await` / `Task`).
  * **NO** utilizar interpolación de cadenas (`$"..."`); usar `string.Format()` o concatenación tradicional.
  * **NO** utilizar la palabra clave `var` ni propiedades auto-implementadas (`{ get; set; }`) si el compilador está restringido a C# 2.0 puro; declarar campos privados explícitos (`private int _id;`) con sus respectivos `get` y `set`, o trabajar con `DataTable` / `DataSet`.
* **Acceso a Datos:** Aunque la referencia histórica menciona ADODB, al tratarse de un proyecto C# en .NET Framework 2.0, debes implementar el acceso a datos nativo mediante **ADO.NET (`System.Data` y `System.Data.SqlClient`)** utilizando `SqlConnection`, `SqlCommand`, `SqlDataAdapter` y `DataTable` / `SqlDataReader`.
* **Estructura Existente:** Respeta los `namespaces` actuales del proyecto (`WebAppPoliMusicV2`, `DAL`, `BLL`) y no modifiques la estructura de carpetas ni la versión del Framework en el `Web.config`.

---

## 2. Base de Datos y Recursos del Espacio de Trabajo

### Acción Previa Requerida:
Antes de escribir el código, **lee y analiza el archivo `BDD_PoliMusic.sql`** ubicado en la carpeta de trabajo para identificar con exactitud:
1. Los nombres de las columnas y tipos de datos de la tabla **`TBL_SONG`** (y sus relaciones con `TBL_ARTIST`, `TBL_ALBUM`, `TBL_CATALOG`, etc., si aplica).
2. La existencia de Procedimientos Almacenados (Stored Procedures) o vistas asociadas a las canciones; si no existen procedimientos almacenados en el script, utiliza consultas SQL parametrizadas (`SqlParameter`) directamente en la capa `DAL`.
3. Revisa la carpeta de recursos multimedia (Assets) del proyecto para enlazar correctamente las rutas de archivos de audio (`.mp3`) o portadas de canciones si están presentes.

### Parámetros de Conexión (SQL Server):
Configura o utiliza la cadena de conexión apuntando al puerto `14333`:

Server=localhost,14333;Database=BDD_PoliMusic;User Id=usr_polimusic;Password=Politecnica1;Encrypt=true;TrustServerCertificate=true;

*(Nota técnica: Si el proveedor `System.Data.SqlClient` de .NET 2.0 genera conflicto con `Encrypt=true;TrustServerCertificate=true;`, provee también la alternativa compatible `Data Source=localhost,14333;Initial Catalog=BDD_PoliMusic;User ID=usr_polimusic;Password=Politecnica1;` centralizada en el archivo `Web.config` o en la clase de conexión existente).*

---

## 3. Diseño Visual y Paleta de Colores Propia (HTML + CSS + JS)
La pantalla **`Song.aspx`** debe presentar una interfaz moderna, original y responsiva inspirada en un reproductor de streaming musical, aplicando estrictamente la siguiente gama cromática personalizada:

* **Fondos principales y contenedores:** Tonos negro profundo y gris carbón (`#0D0D0D`, `#161616`, `#1F1F1F`).
* **Color primario y de énfasis (botones principales, encabezados activos, bordes destacados):** Tomate oscuro / Terracota intenso (`#B03A2E`, `#C0392B`, `#922B21`).
* **Color secundario y de acento (indicadores de reproducción, estados activos, badges, enlaces e íconos):** Verde jade (`#00A86B`, `#148F77`, `#1ABC9C`).
* **Tipografía:** Texto claro (`#F2F4F4` para títulos/texto principal y `#BDC3C7` para texto secundario/metadatos) garantizando alto contraste sobre el fondo oscuro.

### Requerimientos de Interfaz en `Song.aspx`:
* Diseño tipo dashboard/reproductor musical con listado/catálogo de canciones, formulario de gestión (si la actividad requiere inserción/edición/eliminación) y barra o tarjeta de reproducción interactiva con HTML5 `<audio>` y controles personalizados en JavaScript.
* Uso de controles de servidor ASP.NET (`GridView`, `Repeater`, `TextBox`, `Button`, `DropDownList`, `HiddenField`) estilizados mediante clases CSS para integrarse de forma limpia con la paleta oscura, terracota y verde jade.

---

## 4. Entregables Solicitados (Paso a Paso)

Implementa en el proyecto y devuélveme el código completo y documentado de los siguientes tres bloques para completar mi informe:

### Paso 1: Capa de Acceso a Datos (`DAL/Song.cs`)
* Sobre la carpeta **`DAL`**, crea o completa la clase **`Song.cs`**.
* Implementa los métodos necesarios para interactuar con la tabla **`TBL_SONG`** en `BDD_PoliMusic` (ej. `ObtenerCanciones()`, `ObtenerCancionPorId(int id)`, `InsertarCancion(...)`, `ActualizarCancion(...)`, `EliminarCancion(int id)` según las columnas reales de `TBL_SONG`).
* Asegúrate de usar bloques `using` para cerrar correctamente la `SqlConnection` y emplear `SqlParameter` para evitar inyección SQL.

### Paso 2: Capa de Lógica de Negocio (`BLL/Song.cs`)
* Sobre la carpeta **`BLL`**, crea o completa la clase **`Song.cs`**.
* Implementa los métodos públicos que instancien y llamen a los métodos correspondientes de `DAL.Song`, aplicando validaciones básicas de negocio (por ejemplo, verificar que el nombre de la canción o ruta no estén vacíos antes de guardar y que los identificadores sean válidos).

### Paso 3: Presentación y Code-Behind (`Song.aspx` y `Song.aspx.cs`)
* En la raíz (o carpeta correspondiente) del proyecto **`WebAppPoliMusicV2`**, crea la página **`Song.aspx`** junto con su archivo **`Song.aspx.cs`**.
* **En `Song.aspx` (HTML + CSS + JS):**
  * Incluye el diseño completo aplicando las variables o reglas CSS con los códigos hexadecimales exactos solicitados (`#0D0D0D`, `#161616`, `#1F1F1F`, `#B03A2E`, `#C0392B`, `#922B21`, `#00A86B`, `#148F77`, `#1ABC9C`, `#F2F4F4`, `#BDC3C7`).
  * Añade la lógica en JavaScript para que, al seleccionar una canción de la lista, se cargue en el reproductor visual de la página, cambie el estado activo en color verde jade (`#00A86B` / `#1ABC9C`) y permita reproducir/pausar el archivo de audio correspondiente.
* **En `Song.aspx.cs` (Code-Behind en C#):**
  * En el evento `Page_Load` (validando `if (!IsPostBack)`), invoca a la clase `BLL.Song` para cargar el listado de canciones desde `BDD_PoliMusic` y enlazarlo (`DataBind()`) a los controles de la interfaz.
  * Implementa los eventos de botones (`Click`, `RowCommand`, etc.) que consuman los métodos de la capa `BLL` y actualicen la vista.

---

## 5. Formato de Respuesta Esperado
Una vez aplicados los cambios en los archivos del proyecto, presenta en el chat los bloques de código claramente separados bajo los siguientes encabezados para poder documentarlos directamente en el entregable de la actividad:
1. **Código de `DAL/Song.cs`**
2. **Código de `BLL/Song.cs`**
3. **Código de diseño en `Song.aspx` (HTML + CSS + JS)**
4. **Código de `Song.aspx.cs` (Code-Behind en C#)**

## 6. Pantalla sugerecia
# Welcome `nombre.apellido` 🧑‍💻

[Logout](#)

### **Song list:**

| ID Canción | Nombre | Ruta | Reproducciones | Reproducir |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Adventure | ../songFiles/bensound-adventure.mp3 | 0 | `⏸ 0:01 / 3:07 ━━━ 🔊 ⋮` |
| 2 | Dreams | ../songFiles/bensound-dreams.mp3 | 1 | `▶ 0:00 ━━━ 🔇 ⋮` |
| 3 | Energy | ../songFiles/bensound-energy.mp3 | 2 | `▶ 0:00 ━━━ 🔇 ⋮` |
| 4 | Scifi | ../songFiles/bensound-scifi.mp3 | 3 | `▶ 0:00 ━━━ 🔇 ⋮` |
| 5 | Tomorrow | ../songFiles/bensound-tomorrow.mp3 | 4 | `▶ 0:00 ━━━ 🔇 ⋮` |