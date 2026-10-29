using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

namespace WebAppPoliMusicV2
{
    /// <summary>
    /// Lightweight handler used by the JavaScript player to count a reproduction
    /// without reloading the page (it returns a 1x1 transparent GIF).
    /// </summary>
    public class SongPlay : IHttpHandler
    {
        /// <summary>Transparent 1x1 GIF.</summary>
        private static readonly byte[] TRANSPARENT_GIF = new byte[]
        {
            0x47, 0x49, 0x46, 0x38, 0x39, 0x61, 0x01, 0x00, 0x01, 0x00, 0x80, 0x00,
            0x00, 0xFF, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0x21, 0xF9, 0x04, 0x01, 0x00,
            0x00, 0x00, 0x00, 0x2C, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01, 0x00,
            0x00, 0x02, 0x02, 0x44, 0x01, 0x00, 0x3B
        };

        public bool IsReusable
        {
            get { return false; }
        }

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "image/gif";
            context.Response.Cache.SetCacheability(HttpCacheability.NoCache);

            int id = 0;
            string rawId = context.Request.QueryString["id"];
            if (context.User != null && context.User.Identity.IsAuthenticated &&
                int.TryParse(rawId, out id) && id > 0)
            {
                try
                {
                    string strConnString =
                        ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;
                    new BLL.Song(strConnString).RegisterPlay(id);
                }
                catch (SqlException)
                {
                    // The counter is not critical for the player: the error is silently ignored.
                }
            }

            context.Response.BinaryWrite(TRANSPARENT_GIF);
        }
    }
}
