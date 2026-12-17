using MicroserviceSongControllerV5.Contracts;

namespace MicroserviceSongControllerV5.Services;

/// <summary>Operaciones de negocio sobre las canciones (inyectado en los controladores).</summary>
public interface ISongService
{
    Task<IReadOnlyList<SongResponse>> GetAllAsync(CancellationToken cancellationToken = default);

    Task<SongResponse?> GetByIdAsync(int id, CancellationToken cancellationToken = default);

    Task<SongResponse> CreateAsync(CreateSongRequest request, CancellationToken cancellationToken = default);

    /// <summary>Devuelve false cuando no existe una canción con ese id.</summary>
    Task<bool> UpdateAsync(int id, UpdateSongRequest request, CancellationToken cancellationToken = default);

    /// <summary>Devuelve false cuando no existe una canción con ese id.</summary>
    Task<bool> DeleteAsync(int id, CancellationToken cancellationToken = default);
}
