<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="error.aspx.vb" Inherits="SoporteVersion_2._error" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <style type="text/css">
            /*body {
               background-image: url("../images/.jpg");
                background-color: white;
                background-attachment: scroll;
                background-repeat: no-repeat;
                background-position: center;
                background-size: cover;
                line-height: 5px;
            }*/

            .display-1 {
                text-align: center;
                color: #e1b7b7;
            }

                .display-1 .fa {
                    animation: fa-spin 5s infinite linear;
                }

            .display-3 {
                text-align: center;
                color: #df726a;
            }

            .lower-case {
                text-align: center;
            }
        </style>
        <link rel="stylesheet" href="/css/animate.css">
        <link rel="icon" href="/images/a.png" type="images/water.png">
        <link href="/bower_components/font-awesome/css/font-awesome.min.css" rel="stylesheet" />

                <div class="container">
                    <!---- for body container ---->
                    <div class="jumbotron">
                        <h1 class="display-1"><i class="fa  fa-spin fa-cog fa-3x"></i> </h1>
                        <h1 class="display-3">ERROR</h1>
                        <p class="lower-case">Lo sentimos, Pero no posee permisos administrativos.</p>
                        <p class="lower-case">De existir un error comunicar a los Administradores del Sistema.</p>
                    </div>
                    </div>
</asp:Content>
