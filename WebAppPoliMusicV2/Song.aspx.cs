using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV2
{
    /// <summary>
    /// Presentation layer of the Song module.
    /// The page only orchestrates: it asks BLL.Song for the data, binds it to the controls
    /// and translates the results into messages for the user.
    /// </summary>
    public partial class Song : System.Web.UI.Page
    {
        /// <summary>Connection string defined in Web.config.</summary>
        private string strConnString =
            ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // The Forms authentication cookie can outlive the Session: in that case go back to Login.
            if (Session[Util.Constants.USER] == null)
            {
                Response.Redirect("~/Login.aspx", true);
                return;
            }

            if (!Page.IsPostBack)
            {
                LoadUserInformation();
                ResetForm();
                BindGrid();
            }
        }

        /// <summary>
        /// Shows the name, the role and the photo of the authenticated user in the top bar.
        /// </summary>
        private void LoadUserInformation()
        {
            Entities.User user = Session[Util.Constants.USER] as Entities.User;
            if (user == null)
            {
                return;
            }
            litUserName.Text = Server.HtmlEncode(user.UserName);
            litUserRole.Text = (user.UserType == Util.Constants.ID_USER_ADMIN) ? "Administrator" : "Standard user";

            string photo = user.Photo;
            if (photo == null || photo.Trim() == string.Empty)
            {
                photo = "~/userImages/default.jpg";
            }
            imgUserPhoto.ImageUrl = ResolveUrl(photo);
        }

        /// <summary>
        /// Loads the catalog from BDD_PoliMusic and binds it to the GridView.
        /// </summary>
        private void BindGrid()
        {
            try
            {
                BLL.Song bllSong = new BLL.Song(strConnString);
                DataTable dtSong = bllSong.Read(txtSearch.Text, ddlSort.SelectedValue);

                gvSongs.DataSource = dtSong;
                gvSongs.DataBind();

                // Totals for the card header (no LINQ: .NET Framework 2.0).
                int totalPlays = 0;
                foreach (DataRow row in dtSong.Rows)
                {
                    totalPlays = totalPlays + Convert.ToInt32(row["PLAYS"]);
                }
                litTotalSongs.Text = dtSong.Rows.Count.ToString();
                litTotalPlays.Text = totalPlays.ToString();
            }
            catch (SqlException)
            {
                ShowMessage("The song list could not be loaded: the database is not available.", false);
            }
        }

        /// <summary>
        /// Adds the row class (zebra) and the identifier used by the JavaScript player.
        /// </summary>
        protected void gvSongs_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
            {
                return;
            }
            e.Row.CssClass = (e.Row.RowIndex % 2 == 0) ? "row-even" : "row-odd";

            DataRowView rowView = e.Row.DataItem as DataRowView;
            if (rowView != null)
            {
                e.Row.Attributes["data-song-id"] = Convert.ToString(rowView["ID_SONG"]);
            }
        }

        /// <summary>
        /// Handles the "edit" and "delete" buttons of every row.
        /// </summary>
        protected void gvSongs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (int.TryParse(Convert.ToString(e.CommandArgument), out id) == false || id <= 0)
            {
                return;
            }

            if (e.CommandName == "SelectSong")
            {
                LoadSongIntoForm(id);
            }
            else if (e.CommandName == "DeleteSong")
            {
                DeleteSong(id);
            }
        }

        /// <summary>
        /// Fills the management form with the values of the selected song (update mode).
        /// </summary>
        private void LoadSongIntoForm(int id)
        {
            Entities.Song song = new BLL.Song(strConnString).GetById(id);
            if (song == null)
            {
                ShowMessage("The selected song does not exist anymore.", false);
                BindGrid();
                return;
            }
            hfSongId.Value = song.ID.ToString();
            txtSongName.Text = song.Name;
            txtSongPath.Text = song.Path;
            txtPlays.Text = song.Plays.ToString();
            btnSave.Enabled = false;
            btnUpdate.Enabled = true;
            litFormMode.Text = "Editing song #" + song.ID;
            HideMessage();
        }

        /// <summary>
        /// Deletes a song through the business layer and refreshes the view.
        /// </summary>
        private void DeleteSong(int id)
        {
            try
            {
                int rows = new BLL.Song(strConnString).Delete(id);
                if (rows > 0)
                {
                    ShowMessage(string.Format("Song #{0} was deleted from the catalog.", id), true);
                }
                else
                {
                    ShowMessage(string.Format("Song #{0} could not be deleted.", id), false);
                }
                ResetForm();
                BindGrid();
            }
            catch (InvalidOperationException ex)
            {
                ShowMessage(ex.Message, false);
            }
            catch (ArgumentException ex)
            {
                ShowMessage(ex.Message, false);
            }
            catch (SqlException)
            {
                ShowMessage("The song could not be deleted: the database is not available.", false);
            }
        }

        /// <summary>
        /// Inserts a new song (Paso 3: evento Click del botón "Add song").
        /// </summary>
        protected void btnSave_Click(object sender, EventArgs e)
        {
            Entities.Song song = BuildSongFromForm();
            BLL.Song bllSong = new BLL.Song(strConnString);

            string message = bllSong.Validate(song);
            if (message != string.Empty)
            {
                ShowMessage(message, false);
                return;
            }
            message = UploadAudioFile(song);
            if (message != string.Empty)
            {
                ShowMessage(message, false);
                return;
            }

            try
            {
                int newId = bllSong.Save(song);
                ShowMessage(string.Format("Song \"{0}\" was added with ID {1}.", song.Name, newId), true);
                ResetForm();
                BindGrid();
            }
            catch (ArgumentException ex)
            {
                ShowMessage(ex.Message, false);
            }
            catch (SqlException)
            {
                ShowMessage("The song could not be saved: the database is not available.", false);
            }
        }

        /// <summary>
        /// Updates the song loaded in the form (evento Click del botón "Update").
        /// </summary>
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            Entities.Song song = BuildSongFromForm();
            if (song.ID <= 0)
            {
                ShowMessage("Select a song from the list before updating it.", false);
                return;
            }

            BLL.Song bllSong = new BLL.Song(strConnString);
            string message = bllSong.Validate(song);
            if (message != string.Empty)
            {
                ShowMessage(message, false);
                return;
            }
            message = UploadAudioFile(song);
            if (message != string.Empty)
            {
                ShowMessage(message, false);
                return;
            }

            try
            {
                int rows = bllSong.Update(song);
                if (rows > 0)
                {
                    ShowMessage(string.Format("Song #{0} was updated successfully.", song.ID), true);
                }
                else
                {
                    ShowMessage(string.Format("Song #{0} could not be updated.", song.ID), false);
                }
                ResetForm();
                BindGrid();
            }
            catch (ArgumentException ex)
            {
                ShowMessage(ex.Message, false);
            }
            catch (SqlException)
            {
                ShowMessage("The song could not be updated: the database is not available.", false);
            }
        }

        /// <summary>
        /// Leaves the update mode and clears the form.
        /// </summary>
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
            HideMessage();
        }

        /// <summary>
        /// Filters the catalog with the text written in the search box.
        /// </summary>
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            HideMessage();
            BindGrid();
        }

        /// <summary>
        /// Reorders the catalog when the sort criteria changes.
        /// </summary>
        protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
        }

        /// <summary>
        /// Reads the controls of the form and returns the entity to persist.
        /// A plays value of -1 means "not a number" and is rejected by BLL.Song.Validate.
        /// </summary>
        private Entities.Song BuildSongFromForm()
        {
            Entities.Song song = new Entities.Song();

            int id = 0;
            int.TryParse(hfSongId.Value, out id);
            song.ID = id;

            song.Name = txtSongName.Text.Trim();
            song.Path = txtSongPath.Text.Trim();

            int plays = 0;
            string playsText = txtPlays.Text.Trim();
            if (playsText != string.Empty && int.TryParse(playsText, out plays) == false)
            {
                plays = -1; // Not a number: rejected by BLL.Song.Validate.
            }
            song.Plays = plays;

            return song;
        }

        /// <summary>
        /// If the user chose an .mp3 file, it is stored in ~/songFiles/ and the virtual path
        /// of the entity is replaced with the new location.
        /// </summary>
        /// <returns>An empty string on success, otherwise the error message.</returns>
        private string UploadAudioFile(Entities.Song song)
        {
            if (fupSong.HasFile == false)
            {
                return string.Empty;
            }
            string folder = ConfigurationManager.AppSettings["songFolderPath"];
            if (folder == null || folder.Trim() == string.Empty)
            {
                folder = "~/songFiles/";
            }
            folder = folder.Trim();
            if (folder.EndsWith("/") == false)
            {
                folder = folder + "/";
            }

            string fileName = BuildSafeFileName(song.Name);
            string message = new FileManagement().SaveSongOnServer(fupSong, folder, fileName);
            if (message != string.Empty)
            {
                return message;
            }
            song.Path = folder + fileName + ".mp3";
            txtSongPath.Text = song.Path;
            return string.Empty;
        }

        /// <summary>
        /// Converts the song name into a file name without invalid characters.
        /// </summary>
        private static string BuildSafeFileName(string name)
        {
            string fileName = name.Trim().ToLowerInvariant().Replace(' ', '-');
            char[] invalidChars = System.IO.Path.GetInvalidFileNameChars();
            for (int i = 0; i < invalidChars.Length; i++)
            {
                fileName = fileName.Replace(invalidChars[i], '-');
            }
            if (fileName == string.Empty)
            {
                fileName = "song-" + DateTime.Now.Ticks.ToString();
            }
            return fileName;
        }

        /// <summary>
        /// Clears the management form and returns to the "insert" mode.
        /// </summary>
        private void ResetForm()
        {
            hfSongId.Value = "0";
            txtSongName.Text = string.Empty;
            txtSongPath.Text = "~/songFiles/";
            txtPlays.Text = "0";
            btnSave.Enabled = true;
            btnUpdate.Enabled = false;
            litFormMode.Text = "Add a new song to the catalog";
        }

        /// <summary>
        /// Shows a message below the form (green for success, terracotta for errors).
        /// </summary>
        private void ShowMessage(string message, bool success)
        {
            if (message == null || message == string.Empty)
            {
                HideMessage();
                return;
            }
            lblMessage.Visible = true;
            lblMessage.Text = Server.HtmlEncode(message);
            lblMessage.CssClass = success ? "msg msg-ok" : "msg msg-error";
        }

        private void HideMessage()
        {
            lblMessage.Visible = false;
            lblMessage.Text = string.Empty;
        }
    }
}
