using System.ComponentModel.DataAnnotations;

namespace MicroserviceSongControllerV5.Contracts;

/// <summary>Datos devueltos por la API para una canción.</summary>
public sealed record SongResponse(int IdSong, string SongName, string SongPath, int? Plays);

/// <summary>Datos necesarios para crear una canción.</summary>
public sealed record CreateSongRequest
{
    [Required(ErrorMessage = "SongName es obligatorio.")]
    [StringLength(50, ErrorMessage = "SongName no puede superar 50 caracteres.")]
    public string SongName { get; init; } = string.Empty;

    [Required(ErrorMessage = "SongPath es obligatorio.")]
    [StringLength(255, ErrorMessage = "SongPath no puede superar 255 caracteres.")]
    public string SongPath { get; init; } = string.Empty;

    public int? Plays { get; init; }
}

/// <summary>Datos necesarios para actualizar una canción.</summary>
public sealed record UpdateSongRequest
{
    [Required(ErrorMessage = "SongName es obligatorio.")]
    [StringLength(50, ErrorMessage = "SongName no puede superar 50 caracteres.")]
    public string SongName { get; init; } = string.Empty;

    [Required(ErrorMessage = "SongPath es obligatorio.")]
    [StringLength(255, ErrorMessage = "SongPath no puede superar 255 caracteres.")]
    public string SongPath { get; init; } = string.Empty;

    public int? Plays { get; init; }
}
