<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="login.aspx.vb" Inherits="SoporteVersion_2.WebForm6" %>

<html>
<head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>SoporteVeraguas | Login</title>


    <link href="/css/bootstrap.min.css" rel="stylesheet">
    <%--<style type="text/css">
        html {
            position: relative;
            min-height: 100%;
        }

        body {
            font-family: 'Open Sans', sans-serif;
            text-align: center;
            color: #ffffff;
            font-weight: 300;
            font-size: 15px;
            background: #454545;
            /* Margin bottom by footer height (sticky)  */
            margin-bottom: 80px;
        }

        h1, h2, h3, h4, h5, h6 {
            font-weight: 300;
            line-height: normal;
        }

        h1 {
            font-size: 45px;
        }

            h1.logo {
                font-size: 45px;
                padding-top: 100px;
                font-family: 'Lemon', cursive;
            }

        h2.logo {
            font-family: 'Lemon', cursive;
        }

        h2 {
            font-size: 20px;
        }

        h3.logo {
            font-family: 'Lemon', cursive;
        }

        h3 {
            font-size: 17px;
        }

        a {
            color: #fff;
            text-decoration: none;
        }

            a:hover {
                text-decoration: none;
                color: #f0f0f0;
            }


    </style>--%>

    <link href="/font-awesome/css/font-awesome.css" rel="stylesheet">

    <link href="/css/animate.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>

<body class="gray-bg">
    <form id="form1" runat="server" class="form-signin">
        <%--loginscreen animated fadeInDown--%>
        <div class="middle-box text-center  center-block">
            <div>
                <div>

                    <h1 class="logo-name">SV+</h1>
                </div>
                <h3>Sistema de Tramites y controladores </h3>
                <p>
                    Soporte Tecnico, caja de seguro social Veraguas.
                <!--Continually expanded and constantly improved Inspinia Admin Them (IN+)-->
                </p>
                <p>Inicia sesión. Para entrar al sistema.</p>

                <asp:Login ID="Login1" runat="server" class="form-signin animated center-block"
                    OnAuthenticate="Login1_Authenticate" Width="231px">
                    <LayoutTemplate>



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

                <a href="http://10.9.7.240:90/"><small>Validar Usuario</small></a>
                <p class="text-muted text-center"><small></small></p>
                <a class="btn btn-sm btn-white btn-block" href="http://10.9.7.240:85/">Foro Soporte Veraguas</a>
                <a class="btn btn-sm btn-white btn-block" href="http://10.9.7.240:100/">Administrador Soporte Veraguas</a>

                <strong>Copyright &copy;  <%: DateTime.Now.Year %></strong>, All rights reserved
            </div>
        </div>

        <!-- Mainly scripts -->
        <script src="/css/jquery-3.1.1.min.js"></script>
        <script src="/css/bootstrap.min.js"></script>



    </form>
</body>
</html>
