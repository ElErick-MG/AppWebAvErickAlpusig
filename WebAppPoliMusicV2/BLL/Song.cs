using System;
using System.Data;

namespace WebAppPoliMusicV2.BLL
{
    /// <summary>
    /// Business Logic Layer for the songs. It validates the data before delegating to DAL.Song
    /// and keeps the presentation layer free of business rules.
    /// </summary>
    public class Song
    {
        /// <summary>Maximum length of [SONG_NAME] (varchar(50)).</summary>
        private const int MAX_NAME_LENGTH = 50;
        /// <summary>Maximum length of [SONG_PATH] (varchar(255)).</summary>
        private const int MAX_PATH_LENGTH = 255;
        /// <summary>Extension accepted by the player and by FileManagement.</summary>
        private const string REQUIRED_EXTENSION = ".mp3";

        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        /// <summary>
        /// Returns every song ordered by ID (ObtenerCanciones()).
        /// </summary>
        public DataTable Read()
        {
            return new DAL.Song(strConnectionString).Read();
        }

        /// <summary>
        /// Returns the songs filtered by a text term and ordered by the given criteria.
        /// </summary>
        public DataTable Read(string filter, string sortExpression)
        {
            return new DAL.Song(strConnectionString).Read(filter, sortExpression);
        }

        /// <summary>
        /// Returns a song by its identifier (ObtenerCancionPorId(int id)), or null when it does not exist.
        /// </summary>
        public Entities.Song GetById(int id)
        {
            if (!IsValidId(id))
            {
                throw new ArgumentException("The song identifier must be greater than zero.");
            }
            DataTable dtSong = new DAL.Song(strConnectionString).GetById(id);
            if (dtSong == null || dtSong.Rows.Count == 0)
            {
                return null;
            }
            DataRow row = dtSong.Rows[0];
            Entities.Song song = new Entities.Song();
            song.ID = Convert.ToInt32(row["ID_SONG"]);
            song.Name = Convert.ToString(row["SONG_NAME"]);
            song.Path = Convert.ToString(row["SONG_PATH"]);
            song.Plays = (row["PLAYS"] == DBNull.Value) ? 0 : Convert.ToInt32(row["PLAYS"]);
            return song;
        }

        /// <summary>
        /// Inserts a new song after validating the entity (InsertarCancion(...)).
        /// </summary>
        /// <returns>The identity of the new row.</returns>
        public int Save(Entities.Song song)
        {
            string message = Validate(song);
            if (message != string.Empty)
            {
                throw new ArgumentException(message);
            }
            if (new DAL.Song(strConnectionString).ExistsByName(song.Name, 0) > 0)
            {
                throw new ArgumentException("There is already a song registered with that name.");
            }
            return new DAL.Song(strConnectionString).Save(song);
        }

        /// <summary>
        /// Updates an existing song after validating the entity (ActualizarCancion(...)).
        /// </summary>
        /// <returns>The number of affected rows.</returns>
        public int Update(Entities.Song song)
        {
            if (!IsValidId(song.ID))
            {
                throw new ArgumentException("Select a song from the list before updating it.");
            }
            string message = Validate(song);
            if (message != string.Empty)
            {
                throw new ArgumentException(message);
            }
            if (new DAL.Song(strConnectionString).ExistsByName(song.Name, song.ID) > 0)
            {
                throw new ArgumentException("There is already another song registered with that name.");
            }
            return new DAL.Song(strConnectionString).Update(song);
        }

        /// <summary>
        /// Deletes a song (EliminarCancion(int id)). Songs referenced by albums, artists or
        /// playlists are not deleted, so the foreign keys of the database stay consistent.
        /// </summary>
        /// <returns>The number of affected rows.</returns>
        public int Delete(int id)
        {
            if (!IsValidId(id))
            {
                throw new ArgumentException("The song identifier must be greater than zero.");
            }
            DAL.Song dalSong = new DAL.Song(strConnectionString);
            if (dalSong.CountReferences(id) > 0)
            {
                throw new InvalidOperationException(
                    "The song cannot be deleted: it is linked to an album, an artist or a playlist.");
            }
            return dalSong.Delete(id);
        }

        /// <summary>
        /// Adds one play to the counter of the song.
        /// </summary>
        /// <returns>The number of affected rows.</returns>
        public int RegisterPlay(int id)
        {
            if (!IsValidId(id))
            {
                return 0;
            }
            return new DAL.Song(strConnectionString).RegisterPlay(id);
        }

        /// <summary>
        /// Business validations of the entity.
        /// </summary>
        /// <returns>An empty string when the entity is valid, otherwise the error message.</returns>
        public string Validate(Entities.Song song)
        {
            if (song == null)
            {
                return "The song information is required.";
            }
            // The values are trimmed here so the database never stores trailing spaces.
            song.Name = song.Name.Trim();
            song.Path = song.Path.Trim();

            if (song.Name == string.Empty)
            {
                return "The song name is required.";
            }
            if (song.Name.Length > MAX_NAME_LENGTH)
            {
                return string.Format("The song name cannot exceed {0} characters.", MAX_NAME_LENGTH);
            }
            if (song.Path == string.Empty)
            {
                return "The song path is required.";
            }
            if (song.Path.Length > MAX_PATH_LENGTH)
            {
                return string.Format("The song path cannot exceed {0} characters.", MAX_PATH_LENGTH);
            }
            if (song.Path.ToLowerInvariant().EndsWith(REQUIRED_EXTENSION) == false)
            {
                return "The song path must point to a .mp3 file (example: ~/songFiles/bensound-adventure.mp3).";
            }
            if (song.Plays < 0)
            {
                return "The number of plays cannot be negative.";
            }
            return string.Empty;
        }

        /// <summary>
        /// Checks whether the given identifier is a valid primary key.
        /// </summary>
        public bool IsValidId(int id)
        {
            return id > 0;
        }
    }
}
