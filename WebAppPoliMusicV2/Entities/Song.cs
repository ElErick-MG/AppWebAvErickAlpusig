using System;

namespace WebAppPoliMusicV2.Entities
{
    /// <summary>
    /// Represents a row of the [TBL_SONG] table.
    /// Written with explicit backing fields so it stays 100% compatible with C# 2.0.
    /// </summary>
    public class Song
    {
        private int _id;
        private string _name;
        private string _path;
        private int _plays;

        public Song()
        {
            _id = 0;
            _name = string.Empty;
            _path = string.Empty;
            _plays = 0;
        }

        public Song(int id, string name, string path, int plays)
        {
            _id = id;
            _name = name;
            _path = path;
            _plays = plays;
        }

        /// <summary>[ID_SONG] - Primary key (identity).</summary>
        public int ID
        {
            get { return _id; }
            set { _id = value; }
        }

        /// <summary>[SONG_NAME] - Display name of the song (varchar(50)).</summary>
        public string Name
        {
            get { return _name == null ? string.Empty : _name; }
            set { _name = value; }
        }

        /// <summary>[SONG_PATH] - Virtual path of the .mp3 file (varchar(255)).</summary>
        public string Path
        {
            get { return _path == null ? string.Empty : _path; }
            set { _path = value; }
        }

        /// <summary>[PLAYS] - Number of times the song has been played.</summary>
        public int Plays
        {
            get { return _plays; }
            set { _plays = value; }
        }
    }
}
