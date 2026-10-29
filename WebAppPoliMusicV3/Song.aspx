<%@ Page Title="Songs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV3.Song" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style type="text/css">
        /* ===== PoliMusic - Song list (dark streaming player theme) ===== */
        .pm-wrapper {
            background-color: #0D0D0D;
            color: #F2F4F4;
            border-radius: 14px;
            padding: 28px 28px 34px 28px;
            margin-top: 18px;
            box-shadow: 0 0 0 1px #1F1F1F, 0 18px 45px rgba(0, 0, 0, 0.55);
            font-family: "Segoe UI", "Helvetica Neue", Arial, sans-serif;
        }

        .pm-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            padding: 14px 20px;
            background: linear-gradient(135deg, #161616 0%, #1F1F1F 100%);
            border: 1px solid #1F1F1F;
            border-left: 5px solid #B03A2E;
            border-radius: 10px;
            margin-bottom: 26px;
        }

        .pm-welcome {
            font-size: 1.15rem;
            font-weight: 600;
            letter-spacing: 0.4px;
            color: #F2F4F4;
        }

        .pm-welcome .pm-user {
            color: #1ABC9C;
        }

        .pm-btn-logout {
            display: inline-block;
            background-color: #B03A2E;
            color: #F2F4F4 !important;
            border: 1px solid #922B21;
            border-radius: 8px;
            padding: 8px 22px;
            font-weight: 600;
            letter-spacing: 0.5px;
            text-decoration: none;
            transition: background-color 0.25s ease, transform 0.15s ease, box-shadow 0.25s ease;
        }

        .pm-btn-logout:hover {
            background-color: #C0392B;
            box-shadow: 0 6px 18px rgba(192, 57, 43, 0.35);
            transform: translateY(-1px);
        }

        .pm-section-title {
            font-size: 1.6rem;
            font-weight: 700;
            color: #F2F4F4;
            margin: 0 0 16px 0;
            padding-bottom: 10px;
            border-bottom: 3px solid #B03A2E;
            display: inline-block;
        }

        .pm-table-container {
            background-color: #161616;
            border: 1px solid #1F1F1F;
            border-radius: 12px;
            overflow: hidden;
        }

        .pm-table {
            width: 100%;
            border-collapse: collapse;
        }

        .pm-table thead th {
            background-color: #B03A2E;
            color: #F2F4F4;
            text-transform: uppercase;
            font-size: 0.78rem;
            letter-spacing: 1.2px;
            text-align: left;
            padding: 14px 16px;
            border-bottom: 2px solid #922B21;
        }

        .pm-table tbody td {
            padding: 14px 16px;
            color: #BDC3C7;
            border-bottom: 1px solid #1F1F1F;
            vertical-align: middle;
        }

        .pm-table tbody tr {
            transition: background-color 0.2s ease;
        }

        .pm-table tbody tr:hover {
            background-color: #1F1F1F;
        }

        .pm-table tbody tr:last-child td {
            border-bottom: none;
        }

        .pm-cell-id {
            color: #1ABC9C;
            font-weight: 700;
        }

        .pm-cell-name {
            color: #F2F4F4;
            font-weight: 600;
        }

        .pm-cell-path {
            font-family: Consolas, "Courier New", monospace;
            font-size: 0.85rem;
            word-break: break-all;
        }

        .pm-badge-plays {
            display: inline-block;
            min-width: 34px;
            text-align: center;
            background-color: #148F77;
            color: #F2F4F4;
            border-radius: 20px;
            padding: 4px 12px;
            font-weight: 700;
            font-size: 0.85rem;
        }

        .pm-audio {
            width: 240px;
            max-width: 100%;
            height: 36px;
            border-radius: 18px;
            outline: none;
            background-color: #1F1F1F;
        }

        .pm-empty {
            text-align: center;
            padding: 34px 16px;
            color: #BDC3C7;
            font-style: italic;
        }

        .pm-message {
            display: block;
            margin-top: 14px;
            color: #C0392B;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .pm-wrapper {
                padding: 16px 10px 22px 10px;
            }

            .pm-table-container {
                overflow-x: auto;
            }

            .pm-table {
                min-width: 640px;
            }

            .pm-audio {
                width: 200px;
            }
        }
    </style>

    <div class="pm-wrapper">

        <div class="pm-header">
            <span class="pm-welcome">
                Welcome <asp:Label ID="lblWelcome" runat="server" CssClass="pm-user" />
            </span>
            <a href="Logout" class="pm-btn-logout">Logout</a>
        </div>

        <h2 class="pm-section-title">Song list:</h2>

        <div class="pm-table-container">
            <table class="pm-table">
                <thead>
                    <tr>
                        <th scope="col">ID Canción</th>
                        <th scope="col">Nombre</th>
                        <th scope="col">Ruta</th>
                        <th scope="col">Reproducciones</th>
                        <th scope="col">Reproducir</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptSongs" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="pm-cell-id"><%# Eval("ID_SONG") %></td>
                                <td class="pm-cell-name"><%# Eval("SONG_NAME") %></td>
                                <td class="pm-cell-path"><%# Eval("SONG_PATH") %></td>
                                <td>
                                    <span class="pm-badge-plays" id="plays-<%# Eval("ID_SONG") %>"><%# Eval("PLAYS") %></span>
                                </td>
                                <td>
                                    <audio class="pm-audio" controls preload="none"
                                           data-song-id="<%# Eval("ID_SONG") %>"
                                           src="<%# ResolveUrl(Convert.ToString(Eval("SONG_PATH"))) %>">
                                        Tu navegador no soporta el elemento de audio.
                                    </audio>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                        <tr>
                            <td colspan="5" class="pm-empty">No hay canciones registradas.</td>
                        </tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="pm-message" />
    </div>

    <script type="text/javascript">
        (function () {
            "use strict";

            var players = document.querySelectorAll("audio.pm-audio");

            function registerPlay(player) {
                var songId = player.getAttribute("data-song-id");
                if (!songId) { return; }

                var xhr = new XMLHttpRequest();
                xhr.open("POST", "Song.aspx/RegisterPlay", true);
                xhr.setRequestHeader("Content-Type", "application/json; charset=utf-8");
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4 && xhr.status === 200) {
                        var badge = document.getElementById("plays-" + songId);
                        if (badge) {
                            var current = parseInt(badge.innerHTML, 10);
                            badge.innerHTML = (isNaN(current) ? 0 : current) + 1;
                        }
                    }
                };
                xhr.send(JSON.stringify({ id: parseInt(songId, 10) }));
            }

            for (var i = 0; i < players.length; i++) {
                players[i].addEventListener("play", function onPlay() {
                    // Solo cuenta una reproducción por carga de página por canción.
                    this.removeEventListener("play", onPlay);
                    registerPlay(this);
                });
            }
        })();
    </script>

</asp:Content>
