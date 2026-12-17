using MicroserviceSongControllerV5.Models;
using Microsoft.EntityFrameworkCore;

namespace MicroserviceSongControllerV5.Data;

/// <summary>DbContext que mapea la entidad Song con la tabla [TBL_SONG].</summary>
public sealed class SongDbContext(DbContextOptions<SongDbContext> options) : DbContext(options)
{
    public DbSet<Song> Songs => Set<Song>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // Mapeo explícito porque los nombres de columnas son distintos a las propiedades C#.
        modelBuilder.Entity<Song>(entity =>
        {
            entity.ToTable("TBL_SONG");
            entity.HasKey(song => song.IdSong);

            entity.Property(song => song.IdSong)
                .HasColumnName("ID_SONG")
                .ValueGeneratedOnAdd();

            entity.Property(song => song.SongName)
                .HasColumnName("SONG_NAME")
                .HasMaxLength(50)
                .IsRequired();

            entity.Property(song => song.SongPath)
                .HasColumnName("SONG_PATH")
                .HasMaxLength(255)
                .IsRequired();

            entity.Property(song => song.Plays)
                .HasColumnName("PLAYS");
        });
    }
}
