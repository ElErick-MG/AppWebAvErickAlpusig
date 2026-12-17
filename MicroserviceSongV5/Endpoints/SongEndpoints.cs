using System.ComponentModel.DataAnnotations;
using MicroserviceSongV5.Contracts;
using MicroserviceSongV5.Services;

namespace MicroserviceSongV5.Endpoints;

/// <summary>Endpoints minimalistas del CRUD de canciones.</summary>
public static class SongEndpoints
{
    public static RouteGroupBuilder MapSongEndpoints(this IEndpointRouteBuilder routes)
    {
        var songs = routes.MapGroup("/api/songs").WithTags("Songs");

        // READ (todos)
        songs.MapGet("/", async Task<IResult> (ISongService service, CancellationToken ct) =>
        {
            return Results.Ok(await service.GetAllAsync(ct));
        })
        .WithName("GetAllSongs")
        .WithSummary("Devuelve todas las canciones")
        .Produces<IReadOnlyList<SongResponse>>();

        // READ (por id)
        songs.MapGet("/{id:int}", async Task<IResult> (int id, ISongService service, CancellationToken ct) =>
        {
            var song = await service.GetByIdAsync(id, ct);
            return song is null
                ? Results.NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." })
                : Results.Ok(song);
        })
        .WithName("GetSongById")
        .WithSummary("Devuelve una canción por su ID_SONG")
        .Produces<SongResponse>()
        .Produces(StatusCodes.Status404NotFound);

        // CREATE
        songs.MapPost("/", async Task<IResult> (CreateSongRequest request, ISongService service, CancellationToken ct) =>
        {
            var error = Validate(request);
            if (error is not null)
            {
                return Results.BadRequest(new { Message = error });
            }

            var created = await service.CreateAsync(request, ct);
            return Results.Created($"/api/songs/{created.IdSong}", created);
        })
        .WithName("CreateSong")
        .WithSummary("Crea una canción")
        .Produces<SongResponse>(StatusCodes.Status201Created)
        .Produces(StatusCodes.Status400BadRequest);

        // UPDATE
        songs.MapPut("/{id:int}", async Task<IResult> (int id, UpdateSongRequest request, ISongService service, CancellationToken ct) =>
        {
            var error = Validate(request);
            if (error is not null)
            {
                return Results.BadRequest(new { Message = error });
            }

            return await service.UpdateAsync(id, request, ct)
                ? Results.Ok(new { Message = "Canción actualizada.", IdSong = id })
                : Results.NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." });
        })
        .WithName("UpdateSong")
        .WithSummary("Actualiza una canción")
        .Produces(StatusCodes.Status200OK)
        .Produces(StatusCodes.Status400BadRequest)
        .Produces(StatusCodes.Status404NotFound);

        // DELETE
        songs.MapDelete("/{id:int}", async Task<IResult> (int id, ISongService service, CancellationToken ct) =>
        {
            return await service.DeleteAsync(id, ct)
                ? Results.NoContent()
                : Results.NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." });
        })
        .WithName("DeleteSong")
        .WithSummary("Elimina una canción")
        .Produces(StatusCodes.Status204NoContent)
        .Produces(StatusCodes.Status404NotFound);

        return songs;
    }

    // Minimal API no valida DataAnnotations automáticamente: se valida aquí.
    private static string? Validate(object model)
    {
        var results = new List<ValidationResult>();
        return Validator.TryValidateObject(model, new ValidationContext(model), results, validateAllProperties: true)
            ? null
            : string.Join(" ", results.Select(result => result.ErrorMessage));
    }
}
