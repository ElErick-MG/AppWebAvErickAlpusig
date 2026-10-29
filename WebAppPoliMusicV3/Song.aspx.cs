using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV3
{
    public partial class Song : System.Web.UI.Page
    {
        private static string strConnString =
            ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                LoadWelcome();
                BindSongs();
            }
        }

        private void LoadWelcome()
        {
            EntityLayer.PoliMusicV3.User user =
                Session[EntityLayer.PoliMusicV3.Util.Constants.USER] as EntityLayer.PoliMusicV3.User;
            lblWelcome.Text = (user != null && !string.IsNullOrEmpty(user.UserName))
                ? user.UserName
                : User.Identity.Name;
        }

        private void BindSongs()
        {
            try
            {
                DataTable dtSong = new BLL.PoliMusicV3.Song(strConnString).Read();
                rptSongs.DataSource = dtSong;
                rptSongs.DataBind();
                phEmpty.Visible = (dtSong == null || dtSong.Rows.Count == 0);
                lblMessage.Text = string.Empty;
            }
            catch (Exception ex)
            {
                phEmpty.Visible = true;
                lblMessage.Text = "No se pudo cargar la lista de canciones: " + ex.Message;
            }
        }

        [WebMethod]
        public static void RegisterPlay(int id)
        {
            if (id > 0 && HttpContext.Current.User != null &&
                HttpContext.Current.User.Identity.IsAuthenticated)
            {
                new BLL.PoliMusicV3.Song(strConnString).RegisterPlay(id);
            }
        }
    }
}