using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BLL.PoliMusicV3
{
    public class Song
    {
        private const int MAX_NAME_LENGTH = 50;
        private const int MAX_PATH_LENGTH = 255;
        private const string REQUIRED_EXTENSION = ".mp3";

        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        public DataTable Read()
        {
            return new DAL.PoliMusicV3.Song(strConnectionString).Read();
        }

        public EntityLayer.PoliMusicV3.Song GetById(int id)
        {
            if (id <= 0)
            {
                throw new ArgumentException("The song identifier must be greater than zero.");
            }
            DataTable dtSong = new DAL.PoliMusicV3.Song(strConnectionString).GetById(id);
            if (dtSong == null || dtSong.Rows.Count == 0)
            {
                return null;
            }
            DataRow row = dtSong.Rows[0];
            EntityLayer.PoliMusicV3.Song song = new EntityLayer.PoliMusicV3.Song();
            song.ID = Convert.ToInt32(row["ID_SONG"]);
            song.Name = Convert.ToString(row["SONG_NAME"]);
            song.Path = Convert.ToString(row["SONG_PATH"]);
            song.Plays = (row["PLAYS"] == DBNull.Value) ? 0 : Convert.ToInt32(row["PLAYS"]);
            return song;
        }

        public int Save(EntityLayer.PoliMusicV3.Song song)
        {
            string message = Validate(song);
            if (message != string.Empty)
            {
                throw new ArgumentException(message);
            }
            if (new DAL.PoliMusicV3.Song(strConnectionString).ExistsByName(song.Name, 0) > 0)
            {
                throw new ArgumentException("There is already a song registered with that name.");
            }
            return new DAL.PoliMusicV3.Song(strConnectionString).Save(song);
        }

        public int Update(EntityLayer.PoliMusicV3.Song song)
        {
            if (song == null || song.ID <= 0)
            {
                throw new ArgumentException("Select a song from the list before updating it.");
            }
            string message = Validate(song);
            if (message != string.Empty)
            {
                throw new ArgumentException(message);
            }
            if (new DAL.PoliMusicV3.Song(strConnectionString).ExistsByName(song.Name, song.ID) > 0)
            {
                throw new ArgumentException("There is already another song registered with that name.");
            }
            return new DAL.PoliMusicV3.Song(strConnectionString).Update(song);
        }

        public int Delete(int id)
        {
            if (id <= 0)
            {
                throw new ArgumentException("The song identifier must be greater than zero.");
            }
            return new DAL.PoliMusicV3.Song(strConnectionString).Delete(id);
        }

        public int RegisterPlay(int id)
        {
            if (id <= 0)
            {
                return 0;
            }
            return new DAL.PoliMusicV3.Song(strConnectionString).RegisterPlay(id);
        }

        public string Validate(EntityLayer.PoliMusicV3.Song song)
        {
            if (song == null)
            {
                return "The song information is required.";
            }
            song.Name = (song.Name == null) ? string.Empty : song.Name.Trim();
            song.Path = (song.Path == null) ? string.Empty : song.Path.Trim();
            if (song.Name == string.Empty)
            {
                return "The song name is required.";
            }
            if (song.Name.Length > MAX_NAME_LENGTH)
            {
                return "The song name cannot exceed " + MAX_NAME_LENGTH + " characters.";
            }
            if (song.Path == string.Empty)
            {
                return "The song path is required.";
            }
            if (song.Path.Length > MAX_PATH_LENGTH)
            {
                return "The song path cannot exceed " + MAX_PATH_LENGTH + " characters.";
            }
            if (!song.Path.EndsWith(REQUIRED_EXTENSION, StringComparison.OrdinalIgnoreCase))
            {
                return "Only " + REQUIRED_EXTENSION + " files are allowed.";
            }
            if (song.Plays < 0)
            {
                song.Plays = 0;
            }
            return string.Empty;
        }
    }
}
