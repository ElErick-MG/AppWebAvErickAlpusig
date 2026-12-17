namespace MicroserviceSongControllerV5.Models;

/// <summary>Representa una fila de la tabla [TBL_SONG] de BDD_PoliMusic.</summary>
public sealed class Song
{
    /// <summary>[ID_SONG] - clave primaria IDENTITY.</summary>
    public int IdSong { get; set; }

    /// <summary>[SONG_NAME] - varchar(50), obligatorio.</summary>
    public string SongName { get; set; } = string.Empty;

    /// <summary>[SONG_PATH] - varchar(255), obligatorio.</summary>
    public string SongPath { get; set; } = string.Empty;

    /// <summary>[PLAYS] - int nullable.</summary>
    public int? Plays { get; set; }
}
