<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="loginOLD.aspx.vb" Inherits="SoporteVersion_2.login" %>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">
    <link rel="icon" href="../../../../favicon.ico">

    <title>¡Bienvenido!</title>

    <!-- Bootstrap core CSS -->
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="font-awesome-4.3.0/css/font-awesome.min.css" rel="stylesheet" />
    <link href="bootstrap/css/3.0/bootstrap.css" rel="stylesheet" />
    <link href="css/jquery-ui.css" rel="stylesheet" />
    <!-- Custom styles for this template -->
    <link href="bootstrap/css/4.0/floating-labels.css" rel="stylesheet">
    <style type="text/css">
        .auto-style1 {
            margin-bottom: 1.5rem;
            width: 193px;
            height: 193px;
        }
    </style>
</head>

<body>
    <div class="container" />
    <div class="row" />
    <div class="middle-box text-center loginscreen animated fadeInDown" />
    <form id="form1" runat="server" class="form-signin">

        <asp:Login ID="Login1" runat="server" class="form-signin"
            OnAuthenticate="Login1_Authenticate">
            <LayoutTemplate>

                <div class="text-center mb-4">
                    <img class="auto-style1" src="imagenes/PDR-Soporte-300x297.png" alt="" />
                    <h1 class="h3 mb-3 font-weight-normal text-uppercase text-center text-info"><strong>Servidor Soporte Técnico Veraguas</strong></h1>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="UserName" runat="server" placeholder="Usuario" required="" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="Password" type="password" runat="server" placeholder="Contraseña" required="" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="checkbox mb-3">
                    <asp:CheckBox ID="RememberMe" runat="server" Text="Recordármelo la próxima vez." />
                    <p style="color: Red">
                        <asp:Literal ID="FailureText" runat="server" EnableViewState="False"></asp:Literal>
                    </p>
                </div>
                <asp:Button ID="LoginButton" runat="server" CommandName="Login" Text="Inicio de sesión" ValidationGroup="Login1" class="btn btn-lg btn-primary btn-block" />

            </LayoutTemplate>

        </asp:Login>

    </form>
    <footer class="page-footer grey darken-4">
        <div class="footer-copyright">
            <div class="container center" style="text-align: center">
                Copyright ©  <%: DateTime.Now.Year %> - Soporte Veraguas
            </div>
        </div>
    </footer>
</body>
</html>
