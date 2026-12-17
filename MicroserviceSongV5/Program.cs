using MicroserviceSongV5.Data;
using MicroserviceSongV5.Endpoints;
using MicroserviceSongV5.Services;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Cadena de conexión definida en appsettings.json (BDD_PoliMusic -> TBL_SONG).
var connectionString = builder.Configuration.GetConnectionString("BDD_PoliMusicConnectionString")
    ?? throw new InvalidOperationException("Falta la cadena 'BDD_PoliMusicConnectionString' en appsettings.json.");

// Inyección de dependencias: DbContext y servicio de canciones.
builder.Services.AddDbContext<SongDbContext>(options => options.UseSqlServer(connectionString));
builder.Services.AddScoped<ISongService, SongService>();

// Documentación OpenAPI + Swagger UI.
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc("v1", new()
    {
        Title = "MicroserviceSongV5 - Songs API",
        Version = "v1",
        Description = "Microservicio (Minimal API) para el CRUD de TBL_SONG en BDD_PoliMusic."
    });
});

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    // El documento OpenAPI se publica en /openapi/v1.json y la UI en /swagger.
    app.UseSwagger(options => options.RouteTemplate = "openapi/{documentName}.json");
    app.UseSwaggerUI(options =>
    {
        options.SwaggerEndpoint("/openapi/v1.json", "MicroserviceSongV5 v1");
        options.RoutePrefix = "swagger";
    });
}

app.MapSongEndpoints();

app.Run();
