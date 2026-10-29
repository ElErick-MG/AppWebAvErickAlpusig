<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV2.Song" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic · Song module</title>
    <style type="text/css">
        /* ============================================================
           PALETA DE COLORES (PoliMusic)
           Fondos:      #0D0D0D  #161616  #1F1F1F
           Primario:    #B03A2E  #C0392B  #922B21   (tomate / terracota)
           Secundario:  #00A86B  #148F77  #1ABC9C   (verde jade)
           Texto:       #F2F4F4  #BDC3C7
           ============================================================ */
        * {
            box-sizing: border-box;
        }

        html, body {
            margin: 0;
            padding: 0;
        }

        body {
            min-height: 100vh;
            padding-bottom: 108px; /* espacio para la barra del reproductor */
            background-color: #0D0D0D;
            background-image:
                radial-gradient(1100px 520px at 12% -12%, rgba(176, 58, 46, 0.20), rgba(13, 13, 13, 0) 62%),
                radial-gradient(900px 480px at 102% -6%, rgba(0, 168, 107, 0.14), rgba(13, 13, 13, 0) 58%);
            background-repeat: no-repeat;
            color: #F2F4F4;
            font-family: "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            font-size: 14px;
            -webkit-font-smoothing: antialiased;
        }

        a {
            color: #1ABC9C;
        }

        /* ---------- Barra superior ---------- */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 20;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 18px;
            padding: 14px 28px;
            background: rgba(22, 22, 22, 0.94);
            border-bottom: 1px solid #1F1F1F;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-mark {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 44px;
            height: 44px;
            border-radius: 13px;
            background: linear-gradient(135deg, #B03A2E, #922B21);
            color: #F2F4F4;
            font-size: 20px;
            line-height: 1;
            box-shadow: 0 8px 20px rgba(176, 58, 46, 0.38);
        }

        .brand-name {
            font-size: 17px;
            font-weight: 700;
            letter-spacing: 0.6px;
        }

        .brand-sub {
            font-size: 10px;
            letter-spacing: 2.4px;
            text-transform: uppercase;
            color: #BDC3C7;
        }

        .welcome {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #148F77;
            background-color: #1F1F1F;
        }

        .welcome-text {
            font-size: 13px;
            line-height: 1.35;
            color: #BDC3C7;
            text-align: right;
        }

        .welcome-text strong {
            color: #F2F4F4;
            font-size: 14px;
        }

        .welcome-text .role {
            color: #00A86B;
            font-size: 10px;
            letter-spacing: 1.6px;
            text-transform: uppercase;
        }

        .btn-logout {
            padding: 9px 18px;
            border: 1px solid #B03A2E;
            border-radius: 999px;
            color: #F2F4F4;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            text-decoration: none;
            transition: background-color 0.18s ease, border-color 0.18s ease;
        }

        .btn-logout:hover {
            background-color: #B03A2E;
            border-color: #C0392B;
            color: #F2F4F4;
        }

        /* ---------- Layout ---------- */
        .layout {
            display: grid;
            grid-template-columns: minmax(0, 1.65fr) minmax(330px, 1fr);
            gap: 22px;
            width: 100%;
            max-width: 1480px;
            margin: 0 auto;
            padding: 26px 28px 10px 28px;
        }

        .card {
            padding: 20px 22px 24px 22px;
            background-color: #161616;
            border: 1px solid #1F1F1F;
            border-radius: 18px;
            box-shadow: 0 20px 44px rgba(0, 0, 0, 0.45);
        }

        .card-head {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
        }

        .card-title {
            margin: 0 0 5px 0;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: #F2F4F4;
        }

        .card-title span {
            color: #00A86B;
        }

        .card-sub {
            margin: 0;
            font-size: 12px;
            color: #BDC3C7;
        }

        .card-sub b {
            color: #1ABC9C;
            font-weight: 600;
        }

        /* ---------- Controles de entrada ---------- */
        .input, .select {
            padding: 10px 13px;
            background-color: #0D0D0D;
            border: 1px solid #2B2B2B;
            border-radius: 10px;
            color: #F2F4F4;
            font-family: inherit;
            font-size: 13px;
            outline: none;
            transition: border-color 0.18s ease, box-shadow 0.18s ease;
        }

        .input:focus, .select:focus {
            border-color: #148F77;
            box-shadow: 0 0 0 3px rgba(0, 168, 107, 0.16);
        }

        .input::placeholder {
            color: #6E7679;
        }

        .select {
            cursor: pointer;
        }

        .toolbar {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }

        .toolbar .input {
            min-width: 190px;
        }

        .field {
            margin-bottom: 15px;
        }

        .field label {
            display: block;
            margin-bottom: 6px;
            font-size: 10.5px;
            font-weight: 600;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            color: #BDC3C7;
        }

        .field .input, .field .select {
            width: 100%;
        }

        .hint {
            margin: 6px 0 0 0;
            font-size: 11px;
            line-height: 1.5;
            color: #BDC3C7;
            opacity: 0.72;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 18px;
        }

        /* ---------- Botones ---------- */
        .btn {
            padding: 11px 18px;
            border: 1px solid transparent;
            border-radius: 10px;
            font-family: inherit;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            cursor: pointer;
            transition: background 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease, transform 0.18s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #B03A2E, #922B21);
            color: #F2F4F4;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #C0392B, #B03A2E);
            box-shadow: 0 10px 22px rgba(192, 57, 43, 0.34);
        }

        .btn-accent {
            background: linear-gradient(135deg, #00A86B, #148F77);
            color: #0D0D0D;
        }

        .btn-accent:hover {
            background: linear-gradient(135deg, #1ABC9C, #00A86B);
            box-shadow: 0 10px 22px rgba(0, 168, 107, 0.30);
        }

        .btn-ghost {
            background-color: transparent;
            border-color: #2B2B2B;
            color: #BDC3C7;
        }

        .btn-ghost:hover {
            border-color: #B03A2E;
            color: #F2F4F4;
        }

        .btn[disabled] {
            opacity: 0.42;
            cursor: not-allowed;
            box-shadow: none;
        }

        /* ---------- Mensajes ---------- */
        .msg {
            display: block;
            margin-top: 16px;
            padding: 11px 14px;
            border-radius: 10px;
            font-size: 12.5px;
            line-height: 1.5;
            color: #F2F4F4;
        }

        .msg-error {
            background-color: rgba(192, 57, 43, 0.14);
            border: 1px solid rgba(192, 57, 43, 0.48);
        }

        .msg-ok {
            background-color: rgba(0, 168, 107, 0.14);
            border: 1px solid rgba(0, 168, 107, 0.48);
        }

        /* ---------- Tabla de canciones (GridView) ---------- */
        .table-wrap {
            margin-top: 18px;
            overflow-x: auto;
            border: 1px solid #1F1F1F;
            border-radius: 14px;
        }

        .song-grid {
            width: 100%;
            border: 0 none; /* anula el border="1" que emite el GridView */
            border-collapse: collapse;
            font-size: 13px;
        }

        .song-grid th {
            padding: 12px 14px;
            background-color: #1F1F1F;
            border-bottom: 1px solid #262626;
            color: #BDC3C7;
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            text-align: left;
            white-space: nowrap;
        }

        .song-grid td {
            padding: 11px 14px;
            border-top: 1px solid #1F1F1F;
            vertical-align: middle;
            color: #F2F4F4;
        }

        .song-grid tr.row-odd td {
            background-color: #131313;
        }

        .song-grid tr.row-even td {
            background-color: #161616;
        }

        .song-grid tr:hover td {
            background-color: #1C1C1C;
        }

        .col-id {
            width: 56px;
            color: #BDC3C7 !important;
            font-variant-numeric: tabular-nums;
        }

        .col-plays {
            width: 110px;
        }

        .col-play {
            width: 74px;
            text-align: center;
        }

        .col-actions {
            width: 96px;
            white-space: nowrap;
        }

        .song-name {
            font-weight: 600;
            color: #F2F4F4;
        }

        .path {
            display: inline-block;
            max-width: 250px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            vertical-align: middle;
            font-family: Consolas, "Courier New", monospace;
            font-size: 11.5px;
            color: #BDC3C7;
        }

        .badge-plays {
            display: inline-block;
            min-width: 36px;
            padding: 3px 10px;
            background-color: rgba(0, 168, 107, 0.12);
            border: 1px solid rgba(0, 168, 107, 0.42);
            border-radius: 999px;
            color: #1ABC9C;
            font-size: 11.5px;
            font-weight: 700;
            text-align: center;
        }

        .btn-play {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            background-color: #0D0D0D;
            border: 1px solid #2B2B2B;
            border-radius: 50%;
            color: #1ABC9C;
            font-size: 12px;
            line-height: 1;
            text-decoration: none;
            transition: background-color 0.18s ease, color 0.18s ease, transform 0.18s ease;
        }

        .btn-play:hover {
            background-color: #00A86B;
            border-color: #00A86B;
            color: #0D0D0D;
            transform: scale(1.07);
        }

        .btn-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            margin-right: 4px;
            background-color: transparent;
            border: 1px solid #2B2B2B;
            border-radius: 9px;
            color: #BDC3C7;
            font-size: 12px;
            line-height: 1;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-icon:hover {
            border-color: #148F77;
            color: #1ABC9C;
        }

        .btn-icon.danger:hover {
            background-color: #922B21;
            border-color: #922B21;
            color: #F2F4F4;
        }

        /* Fila activa: verde jade */
        .song-grid tr.playing td {
            background-color: rgba(0, 168, 107, 0.10) !important;
        }

        .song-grid tr.playing td:first-child {
            box-shadow: inset 3px 0 0 #00A86B;
        }

        .song-grid tr.playing .song-name,
        .song-grid tr.playing .col-id {
            color: #1ABC9C !important;
        }

        .song-grid tr.playing .btn-play {
            background-color: #00A86B;
            border-color: #00A86B;
            color: #0D0D0D;
        }

        .empty-state {
            padding: 42px 18px;
            text-align: center;
            font-size: 13px;
            color: #BDC3C7;
        }

        .empty-state strong {
            display: block;
            margin-bottom: 6px;
            color: #F2F4F4;
        }

        /* ---------- Barra del reproductor ---------- */
        .player-bar {
            position: fixed;
            right: 0;
            bottom: 0;
            left: 0;
            z-index: 30;
            display: grid;
            grid-template-columns: minmax(190px, 1.05fr) auto minmax(230px, 1.7fr) auto;
            align-items: center;
            gap: 22px;
            padding: 13px 28px;
            background: rgba(22, 22, 22, 0.98);
            border-top: 1px solid #1F1F1F;
            box-shadow: 0 -14px 34px rgba(0, 0, 0, 0.62);
        }

        .player-song {
            display: flex;
            align-items: center;
            gap: 12px;
            min-width: 0;
        }

        .player-art {
            display: flex;
            align-items: center;
            justify-content: center;
            flex: 0 0 auto;
            width: 46px;
            height: 46px;
            border-radius: 12px;
            background: linear-gradient(135deg, #B03A2E, #922B21);
            color: #F2F4F4;
            font-size: 19px;
            line-height: 1;
        }

        .player-meta {
            min-width: 0;
        }

        .player-title {
            font-size: 13.5px;
            font-weight: 600;
            color: #F2F4F4;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .player-sub {
            margin-top: 2px;
            font-size: 11px;
            color: #BDC3C7;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .player-sub.live {
            color: #00A86B;
        }

        .btn-main {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 52px;
            height: 52px;
            background: linear-gradient(135deg, #00A86B, #148F77);
            border: none;
            border-radius: 50%;
            color: #0D0D0D;
            font-size: 17px;
            line-height: 1;
            cursor: pointer;
            transition: background 0.18s ease, transform 0.18s ease;
        }

        .btn-main:hover {
            background: linear-gradient(135deg, #1ABC9C, #00A86B);
            transform: scale(1.05);
        }

        .progress-wrap {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .time {
            min-width: 40px;
            color: #BDC3C7;
            font-size: 11.5px;
            font-variant-numeric: tabular-nums;
            text-align: center;
        }

        .volume-wrap {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-mute {
            width: 32px;
            height: 32px;
            background-color: transparent;
            border: none;
            border-radius: 8px;
            color: #BDC3C7;
            font-size: 15px;
            line-height: 1;
            cursor: pointer;
        }

        .btn-mute:hover {
            background-color: #1F1F1F;
            color: #1ABC9C;
        }

        input[type="range"] {
            height: 4px;
            margin: 0;
            padding: 0;
            background-color: #1F1F1F;
            border-radius: 999px;
            outline: none;
            cursor: pointer;
            -webkit-appearance: none;
            appearance: none;
        }

        input[type="range"].seek {
            width: 100%;
        }

        input[type="range"].vol {
            width: 88px;
        }

        input[type="range"]::-webkit-slider-thumb {
            width: 13px;
            height: 13px;
            background-color: #00A86B;
            border: 2px solid #0D0D0D;
            border-radius: 50%;
            box-shadow: 0 0 0 3px rgba(0, 168, 107, 0.22);
            -webkit-appearance: none;
            appearance: none;
        }

        input[type="range"]::-moz-range-thumb {
            width: 13px;
            height: 13px;
            background-color: #00A86B;
            border: none;
            border-radius: 50%;
        }

        #audioPlayer {
            display: none;
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 1080px) {
            .layout {
                grid-template-columns: minmax(0, 1fr);
            }

            .welcome-text {
                display: none;
            }
        }

        @media (max-width: 820px) {
            .topbar {
                padding: 12px 16px;
            }

            .layout {
                padding: 18px 16px 8px 16px;
            }

            .card {
                padding: 16px;
                border-radius: 14px;
            }

            .player-bar {
                grid-template-columns: minmax(0, 1fr) auto;
                grid-template-areas:
                    "song main"
                    "progress progress";
                gap: 10px 16px;
                padding: 10px 16px;
            }

            .player-song {
                grid-area: song;
            }

            .btn-main {
                grid-area: main;
                width: 44px;
                height: 44px;
            }

            .progress-wrap {
                grid-area: progress;
            }

            .volume-wrap {
                display: none;
            }

            .path {
                max-width: 140px;
            }

            body {
                padding-bottom: 132px;
            }
        }

        @media (max-width: 640px) {
            /* En pantallas pequeñas la ruta completa no aporta: se oculta la 3ª columna */
            .song-grid th:nth-child(3),
            .song-grid td:nth-child(3) {
                display: none;
            }

            .toolbar .input {
                min-width: 130px;
            }
        }
    </style>
</head>
<body>
    <form id="formSong" runat="server">

        <!-- ================= Barra superior ================= -->
        <header class="topbar">
            <div class="brand">
                <div class="brand-mark">&#9835;</div>
                <div>
                    <div class="brand-name">PoliMusic</div>
                    <div class="brand-sub">Song module</div>
                </div>
            </div>

            <div class="welcome">
                <asp:Image ID="imgUserPhoto" runat="server" CssClass="avatar" AlternateText="User photo" />
                <div class="welcome-text">
                    Welcome <strong><asp:Literal ID="litUserName" runat="server" /></strong><br />
                    <span class="role"><asp:Literal ID="litUserRole" runat="server" /></span>
                </div>
                <asp:HyperLink ID="lnkLogout" runat="server" CssClass="btn-logout" NavigateUrl="~/logout.aspx">Logout</asp:HyperLink>
            </div>
        </header>

        <!-- ================= Contenido ================= -->
        <main class="layout">

            <!-- ---------- Catálogo de canciones ---------- -->
            <section class="card">
                <div class="card-head">
                    <div>
                        <h2 class="card-title">Song <span>list</span></h2>
                        <p class="card-sub">
                            <b><asp:Literal ID="litTotalSongs" runat="server" Text="0" /></b> songs &middot;
                            <b><asp:Literal ID="litTotalPlays" runat="server" Text="0" /></b> total plays
                        </p>
                    </div>
                    <div class="toolbar">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="input" placeholder="Search by name or path..." MaxLength="50" />
                        <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearch_Click" />
                        <asp:DropDownList ID="ddlSort" runat="server" CssClass="select" AutoPostBack="True" OnSelectedIndexChanged="ddlSort_SelectedIndexChanged">
                            <asp:ListItem Value="ID" Text="Sort: ID" />
                            <asp:ListItem Value="NAME" Text="Sort: Name" />
                            <asp:ListItem Value="PLAYS" Text="Sort: Plays" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="table-wrap">
                    <asp:GridView ID="gvSongs" runat="server"
                        CssClass="song-grid"
                        AutoGenerateColumns="False"
                        GridLines="None"
                        UseAccessibleHeader="True"
                        OnRowCommand="gvSongs_RowCommand"
                        OnRowDataBound="gvSongs_RowDataBound">
                        <Columns>
                            <asp:BoundField DataField="ID_SONG" HeaderText="ID" ItemStyle-CssClass="col-id" />
                            <asp:TemplateField HeaderText="Song name">
                                <ItemTemplate>
                                    <span class="song-name"><%# Server.HtmlEncode(Convert.ToString(Eval("SONG_NAME"))) %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Path">
                                <ItemTemplate>
                                    <span class="path" title="<%# Server.HtmlEncode(Convert.ToString(Eval("SONG_PATH"))) %>"><%# Server.HtmlEncode(Convert.ToString(Eval("SONG_PATH"))) %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Plays" ItemStyle-CssClass="col-plays">
                                <ItemTemplate>
                                    <span class="badge-plays" data-song-id="<%# Eval("ID_SONG") %>" data-plays="<%# Eval("PLAYS") %>"><%# Eval("PLAYS") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Play" ItemStyle-CssClass="col-play">
                                <ItemTemplate>
                                    <a href="javascript:void(0);" class="btn-play" title="Play / pause"
                                        data-id="<%# Eval("ID_SONG") %>"
                                        data-name="<%# Server.HtmlEncode(Convert.ToString(Eval("SONG_NAME"))) %>"
                                        data-path="<%# Server.HtmlEncode(ResolveUrl(Convert.ToString(Eval("SONG_PATH")))) %>"
                                        onclick="return playFromRow(this);">&#9654;</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions" ItemStyle-CssClass="col-actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkEdit" runat="server" CssClass="btn-icon" ToolTip="Load in the form"
                                        CommandName="SelectSong" CommandArgument='<%# Eval("ID_SONG") %>' CausesValidation="false">&#9998;</asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CssClass="btn-icon danger" ToolTip="Delete song"
                                        CommandName="DeleteSong" CommandArgument='<%# Eval("ID_SONG") %>' CausesValidation="false"
                                        OnClientClick="return confirm('Delete this song from the catalog?');">&#10005;</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="empty-state">
                                <strong>No songs found</strong>
                                Add a new song with the form on the right or clear the search filter.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </section>

            <!-- ---------- Formulario de gestión ---------- -->
            <aside class="card">
                <div class="card-head">
                    <div>
                        <h2 class="card-title">Song <span>manager</span></h2>
                        <p class="card-sub"><asp:Literal ID="litFormMode" runat="server" Text="Add a new song to the catalog" /></p>
                    </div>
                </div>

                <asp:HiddenField ID="hfSongId" runat="server" Value="0" />

                <div class="field" style="margin-top: 18px;">
                    <label for="txtSongName">Song name *</label>
                    <asp:TextBox ID="txtSongName" runat="server" CssClass="input" MaxLength="50" placeholder="Adventure" />
                </div>

                <div class="field">
                    <label for="txtSongPath">Song path *</label>
                    <asp:TextBox ID="txtSongPath" runat="server" CssClass="input" MaxLength="255" placeholder="~/songFiles/bensound-adventure.mp3" />
                    <p class="hint">Virtual path of the .mp3 file (max. 255 characters).</p>
                </div>

                <div class="field">
                    <label for="txtPlays">Plays</label>
                    <asp:TextBox ID="txtPlays" runat="server" CssClass="input" MaxLength="9" Text="0" />
                </div>

                <div class="field">
                    <label for="fupSong">Audio file (.mp3)</label>
                    <asp:FileUpload ID="fupSong" runat="server" CssClass="input" />
                    <p class="hint">Optional: if you upload a file, the path is generated automatically (max. 50 MB).</p>
                </div>

                <div class="actions">
                    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-accent" Text="Add song" OnClick="btnSave_Click" />
                    <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdate_Click" Enabled="False" />
                    <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-ghost" Text="Clear" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="msg" Visible="False"></asp:Label>
            </aside>
        </main>

        <!-- ================= Reproductor ================= -->
        <div class="player-bar">
            <div class="player-song">
                <div class="player-art">&#9835;</div>
                <div class="player-meta">
                    <div class="player-title" id="playerTitle">No song selected</div>
                    <div class="player-sub" id="playerSub">Pick a song from the list to start listening</div>
                </div>
            </div>

            <button type="button" class="btn-main" id="btnPlayPause" title="Play / pause" onclick="togglePlay();">&#9654;</button>

            <div class="progress-wrap">
                <span class="time" id="currentTime">0:00</span>
                <input type="range" class="seek" id="seekBar" min="0" max="100" step="0.1" value="0" oninput="seekTo(this.value);" onchange="seekTo(this.value);" />
                <span class="time" id="duration">0:00</span>
            </div>

            <div class="volume-wrap">
                <button type="button" class="btn-mute" id="btnMute" title="Mute / unmute" onclick="toggleMute();">&#128266;</button>
                <input type="range" class="vol" id="volumeBar" min="0" max="1" step="0.05" value="1" oninput="changeVolume(this.value);" onchange="changeVolume(this.value);" />
            </div>

            <audio id="audioPlayer" preload="metadata"></audio>
        </div>
    </form>

    <script type="text/javascript">
        // ============================================================
        // Reproductor de audio: selección de canción, play/pause,
        // barra de progreso, volumen y resaltado en verde jade.
        // ============================================================
        (function () {
            var audio = document.getElementById('audioPlayer');
            var btnMain = document.getElementById('btnPlayPause');
            var btnMute = document.getElementById('btnMute');
            var seek = document.getElementById('seekBar');
            var vol = document.getElementById('volumeBar');
            var elCurrent = document.getElementById('currentTime');
            var elDuration = document.getElementById('duration');
            var elTitle = document.getElementById('playerTitle');
            var elSub = document.getElementById('playerSub');

            var currentId = 0;
            var currentPath = '';
            var counted = false;
            var lastVolume = 1;

            var ICON_PLAY = '\u25B6';
            var ICON_PAUSE = '\u23F8';
            var ICON_VOLUME = '\uD83D\uDD0A';
            var ICON_MUTED = '\uD83D\uDD07';

            function formatTime(seconds) {
                if (!isFinite(seconds) || seconds < 0) { return '0:00'; }
                var minutes = Math.floor(seconds / 60);
                var rest = Math.floor(seconds % 60);
                return minutes + ':' + (rest < 10 ? '0' + rest : rest);
            }

            function paintRange(element, color) {
                var value = parseFloat(element.value) || 0;
                var min = parseFloat(element.min) || 0;
                var max = parseFloat(element.max) || 100;
                var percent = ((value - min) / (max - min)) * 100;
                element.style.background = 'linear-gradient(to right, ' + color + ' 0%, ' + color + ' ' +
                    percent + '%, #1F1F1F ' + percent + '%, #1F1F1F 100%)';
            }

            function hasClass(element, name) {
                return (' ' + element.className + ' ').indexOf(' ' + name + ' ') > -1;
            }

            // Writes plain text (never HTML) inside the player labels.
            function setText(element, value) {
                if ('textContent' in element) {
                    element.textContent = value;
                } else {
                    element.innerText = value;
                }
            }

            function setIcons() {
                btnMain.innerHTML = (audio.paused || audio.ended) ? ICON_PLAY : ICON_PAUSE;
            }

            // Resalta la fila activa (verde jade) y actualiza los iconos de la tabla.
            function setActiveRow(id) {
                var rows = document.querySelectorAll('.song-grid tr[data-song-id]');
                for (var i = 0; i < rows.length; i++) {
                    var rowId = parseInt(rows[i].getAttribute('data-song-id'), 10);
                    if (rowId === id) {
                        if (!hasClass(rows[i], 'playing')) { rows[i].className = rows[i].className + ' playing'; }
                    } else if (hasClass(rows[i], 'playing')) {
                        rows[i].className = rows[i].className.replace(' playing', '');
                    }
                }
                var buttons = document.querySelectorAll('.btn-play');
                for (var j = 0; j < buttons.length; j++) {
                    var buttonId = parseInt(buttons[j].getAttribute('data-id'), 10);
                    buttons[j].innerHTML = (buttonId === id && !audio.paused) ? ICON_PAUSE : ICON_PLAY;
                }
            }

            // Contabiliza una reproducción sin recargar la página (SongPlay.ashx).
            function registerPlay(id) {
                if (!id || id <= 0) { return; }
                var ping = new Image();
                ping.src = 'SongPlay.ashx?id=' + encodeURIComponent(id) + '&t=' + new Date().getTime();
                var badge = document.querySelector('.badge-plays[data-song-id="' + id + '"]');
                if (badge) {
                    var plays = parseInt(badge.getAttribute('data-plays'), 10) || 0;
                    plays = plays + 1;
                    badge.setAttribute('data-plays', plays);
                    badge.innerHTML = plays;
                }
            }

            // Carga y reproduce la canción elegida en la tabla.
            window.playFromRow = function (link) {
                var id = parseInt(link.getAttribute('data-id'), 10) || 0;
                if (id <= 0) { return false; }
                if (id === currentId) {
                    window.togglePlay();
                    return false;
                }
                currentId = id;
                counted = false;
                currentPath = link.getAttribute('data-path') || '';

                setText(elTitle, link.getAttribute('data-name') || '');
                elSub.className = 'player-sub';
                setText(elSub, currentPath);
                setText(elCurrent, '0:00');
                setText(elDuration, '0:00');
                seek.value = 0;
                paintRange(seek, '#00A86B');

                audio.pause();
                audio.src = currentPath;
                audio.load();

                var promise = audio.play();
                if (promise && typeof promise.then === 'function') {
                    promise['catch'](function () {
                        elSub.className = 'player-sub';
                        setText(elSub, 'The browser blocked autoplay: press the play button to start.');
                    });
                }
                setIcons();
                setActiveRow(currentId);
                return false;
            };

            window.togglePlay = function () {
                if (currentId === 0) {
                    var first = document.querySelector('.btn-play');
                    if (first) { window.playFromRow(first); }
                    return;
                }
                if (audio.paused || audio.ended) {
                    audio.play();
                } else {
                    audio.pause();
                }
            };

            window.seekTo = function (value) {
                if (audio.duration > 0) {
                    audio.currentTime = (parseFloat(value) / 100) * audio.duration;
                }
                paintRange(seek, '#00A86B');
            };

            window.changeVolume = function (value) {
                var volume = parseFloat(value);
                if (isNaN(volume)) { return; }
                audio.volume = volume;
                audio.muted = (volume === 0);
                if (volume > 0) { lastVolume = volume; }
                btnMute.innerHTML = audio.muted ? ICON_MUTED : ICON_VOLUME;
                paintRange(vol, '#1ABC9C');
            };

            window.toggleMute = function () {
                if (audio.muted || audio.volume === 0) {
                    audio.muted = false;
                    audio.volume = (lastVolume > 0) ? lastVolume : 1;
                    vol.value = audio.volume;
                } else {
                    lastVolume = audio.volume;
                    audio.muted = true;
                }
                btnMute.innerHTML = audio.muted ? ICON_MUTED : ICON_VOLUME;
                paintRange(vol, '#1ABC9C');
            };

            audio.addEventListener('loadedmetadata', function () {
                setText(elDuration, formatTime(audio.duration));
            });

            audio.addEventListener('timeupdate', function () {
                if (audio.duration > 0) {
                    seek.value = (audio.currentTime / audio.duration) * 100;
                }
                setText(elCurrent, formatTime(audio.currentTime));
                paintRange(seek, '#00A86B');
            });

            audio.addEventListener('play', function () {
                elSub.className = 'player-sub live';
                setText(elSub, 'Now playing \u00B7 ' + elTitle.textContent);
                if (!counted) {
                    counted = true;
                    registerPlay(currentId);
                }
                setIcons();
                setActiveRow(currentId);
            });

            audio.addEventListener('pause', function () {
                elSub.className = 'player-sub';
                setText(elSub, currentPath);
                setIcons();
                setActiveRow(currentId);
            });

            audio.addEventListener('ended', function () {
                counted = false;
                elSub.className = 'player-sub';
                setText(elSub, currentPath);
                setIcons();
                setActiveRow(currentId);
            });

            audio.addEventListener('error', function () {
                elSub.className = 'player-sub';
                setText(elSub, 'The audio file could not be loaded. Check the path.');
            });

            document.addEventListener('keydown', function (event) {
                var target = event.target || event.srcElement;
                var tag = (target.tagName || '').toLowerCase();
                if (tag === 'input' || tag === 'textarea' || tag === 'select' || tag === 'button' || tag === 'a') { return; }
                if (event.keyCode === 32) {
                    event.preventDefault();
                    window.togglePlay();
                }
            });

            paintRange(seek, '#00A86B');
            paintRange(vol, '#1ABC9C');
            setIcons();
        })();
    </script>
</body>
</html>
