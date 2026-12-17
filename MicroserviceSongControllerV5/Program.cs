using MicroserviceSongControllerV5.Data;
using MicroserviceSongControllerV5.Services;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Cadena de conexión definida en appsettings.json (BDD_PoliMusic -> TBL_SONG).
var connectionString = builder.Configuration.GetConnectionString("BDD_PoliMusicConnectionString")
    ?? throw new InvalidOperationException("Falta la cadena 'BDD_PoliMusicConnectionString' en appsettings.json.");

// Inyección de dependencias: DbContext e interfaz + implementación del servicio.
builder.Services.AddDbContext<SongDbContext>(options => options.UseSqlServer(connectionString));
builder.Services.AddScoped<ISongService, SongService>();

builder.Services.AddControllers();

// Documentación OpenAPI + Swagger UI.
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc("v1", new()
    {
        Title = "MicroserviceSongControllerV5 - Songs API",
        Version = "v1",
        Description = "Microservicio (Controllers) para el CRUD de TBL_SONG en BDD_PoliMusic."
    });
});

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    // El documento OpenAPI se publica en /openapi/v1.json y la UI en /swagger.
    app.UseSwagger(options => options.RouteTemplate = "openapi/{documentName}.json");
    app.UseSwaggerUI(options =>
    {
        options.SwaggerEndpoint("/openapi/v1.json", "MicroserviceSongControllerV5 v1");
        options.RoutePrefix = "swagger";
    });
}

app.UseAuthorization();

app.MapControllers();

app.Run();
