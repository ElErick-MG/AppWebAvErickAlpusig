using MicroserviceSongControllerV5.Contracts;
using MicroserviceSongControllerV5.Data;
using MicroserviceSongControllerV5.Models;
using Microsoft.EntityFrameworkCore;

namespace MicroserviceSongControllerV5.Services;

/// <summary>Implementación del servicio de canciones con Entity Framework Core.</summary>
public sealed class SongService(SongDbContext context) : ISongService
{
    public async Task<IReadOnlyList<SongResponse>> GetAllAsync(CancellationToken cancellationToken = default)
    {
        return await context.Songs
            .AsNoTracking()
            .OrderBy(song => song.IdSong)
            .Select(song => ToResponse(song))
            .ToListAsync(cancellationToken);
    }

    public async Task<SongResponse?> GetByIdAsync(int id, CancellationToken cancellationToken = default)
    {
        var song = await context.Songs
            .AsNoTracking()
            .FirstOrDefaultAsync(song => song.IdSong == id, cancellationToken);

        return song is null ? null : ToResponse(song);
    }

    public async Task<SongResponse> CreateAsync(CreateSongRequest request, CancellationToken cancellationToken = default)
    {
        var song = new Song
        {
            SongName = request.SongName,
            SongPath = request.SongPath,
            Plays = request.Plays
        };

        context.Songs.Add(song);
        await context.SaveChangesAsync(cancellationToken);

        return ToResponse(song);
    }

    public async Task<bool> UpdateAsync(int id, UpdateSongRequest request, CancellationToken cancellationToken = default)
    {
        var song = await context.Songs.FindAsync([id], cancellationToken);
        if (song is null)
        {
            return false;
        }

        song.SongName = request.SongName;
        song.SongPath = request.SongPath;
        song.Plays = request.Plays;

        await context.SaveChangesAsync(cancellationToken);
        return true;
    }

    public async Task<bool> DeleteAsync(int id, CancellationToken cancellationToken = default)
    {
        var song = await context.Songs.FindAsync([id], cancellationToken);
        if (song is null)
        {
            return false;
        }

        context.Songs.Remove(song);
        await context.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static SongResponse ToResponse(Song song) =>
        new(song.IdSong, song.SongName, song.SongPath, song.Plays);
}
