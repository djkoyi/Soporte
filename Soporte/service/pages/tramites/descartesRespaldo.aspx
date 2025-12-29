<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="descartesRespaldo.aspx.vb" Inherits="SoporteVersion_2.descartesRespaldo" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </cc1:ToolkitScriptManager>
    <!-- bootstrap datepicker -->
    <link rel="stylesheet" href="/bower_components/bootstrap-datepicker/dist/css/bootstrap-datepicker.min.css">

    <!-- InputMask -->
    <script src="/plugins/input-mask/jquery.inputmask.js"></script>
    <script src="/plugins/input-mask/jquery.inputmask.date.extensions.js"></script>
    <script src="/plugins/input-mask/jquery.inputmask.extensions.js"></script>
    <!-- date-range-picker -->
    <script src="/bower_components/moment/min/moment.min.js"></script>
    <script src="/bower_components/bootstrap-daterangepicker/daterangepicker.js"></script>
    <!-- bootstrap datepicker -->
    <script src="/bower_components/bootstrap-datepicker/dist/js/bootstrap-datepicker.min.js"></script>

    <script src="/bower_components/bootstrap-datepicker/dist/locales/bootstrap-datepicker.es.min.js"></script>

    <!-- jQuery 3 -->
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
    <script>
        $(function () {
            //Date picker
            $('#<%=datepicker.ClientID%>').datepicker({
                format: "dd/mm/yyyy",
                todayBtn: "linked",
                clearBtn: true,
                language: "es",
                daysOfWeekDisabled: "0,6",
                autoclose: true,
                todayHighlight: true
            })

        })
    </script>

    <style>
        label {
            padding: 12px 12px 12px 0;
            display: inline-block;
        }

        input[type=submit]:hover {
            background-color: #45a049;
        }

        .col-22 {
            float: left;
            width: 30%;
            margin-top: 6px;
            margin-right: 25px;
            font-size: small;
            margin-left: 34%;
        }

        .col-02 {
            float: left;
            width: 15%;
            margin-top: 0px;
            margin-right: 0px;
            font-size: small;
            margin-left: 53%;
        }

        .col-21 {
            float: left;
            width: 15%;
            margin-top: 6px;
            margin-right: 25px;
            font-size: small;
            margin-left: 28%;
        }

        .col-23 {
            float: left;
            width: 50%;
            margin-top: 6px;
            text-align: center;
        }

        .col-25 {
            float: left;
            width: 25%;
            margin-top: 6px;
            margin-left: 25px;
            font-size: small;
        }

        .col-75 {
            float: left;
            width: 50%;
            margin-top: 6px;
        }

        .row:after {
            content: "";
            display: table;
            clear: both;
        }

        .auto-style7 {
            width: 55px;
        }

        .auto-style9 {
            display: block;
            font-size: 14px;
            line-height: 1.42857143;
            color: #555;
            border-radius: 4px;
            -webkit-box-shadow: inset 0 1px 1px rgba(0, 0, 0, .075);
            box-shadow: inset 0 1px 1px rgba(0, 0, 0, .075);
            -webkit-transition: border-color ease-in-out .15s, -webkit-box-shadow ease-in-out .15s;
            -o-transition: border-color ease-in-out .15s, box-shadow ease-in-out .15s;
            transition: border-color ease-in-out .15s, box-shadow ease-in-out .15s;
            border: 1px solid #ccc;
            padding: 6px 12px;
            background-color: #fff;
            background-image: none;
        }

        .auto-style10 {
            width: 170px;
        }

        .auto-style11 {
            width: 75px;
        }

        .auto-style13 {
            width: 48px;
        }

        .auto-style14 {
            width: 165px;
        }

        .auto-style15 {
            width: 175px;
        }

        .auto-style16 {
            width: 203px;
        }

        .auto-style17 {
            margin-left: auto;
            margin-right: auto;
            padding-left: 15px;
            padding-right: 15px;
        }

        .auto-style20 {
            float: left;
            width: 59%;
            margin-top: 6px;
            margin-right: 25px;
            font-size: small;
            margin-left: 25%;
        }

        .auto-style21 {
            display: block;
            font-size: 14px;
            line-height: 1.42857143;
            color: #555;
            border-radius: 4px;
            -webkit-box-shadow: inset 0 1px 1px rgba(0, 0, 0, .075);
            box-shadow: inset 0 1px 1px rgba(0, 0, 0, .075);
            -webkit-transition: border-color ease-in-out .15s, -webkit-box-shadow ease-in-out .15s;
            -o-transition: border-color ease-in-out .15s, box-shadow ease-in-out .15s;
            transition: border-color ease-in-out .15s, box-shadow ease-in-out .15s;
            border: 1px solid #ccc;
            padding: 6px 12px;
            background-color: #fff;
            background-image: none;
            margin-right: 0;
        }

        .auto-style22 {
            text-align: center;
        }

        .auto-style23 {
            width: 331px;
        }

        .auto-style24 {
            width: 272px;
        }

        .auto-style25 {
            font-size: small;
        }

        .auto-style26 {
            float: left;
            width: 25%;
            margin-top: 6px;
            margin-left: 25px;
            font-size: medium;
        }

        .auto-style27 {
        }
    </style>


<%--     <script type="text/javascript">
        function EnableControl() {
            var txtBox1 = document.getElementById('<%=Contraseña.ClientID %>');
            var txtBox = document.getElementById('<%=RepetirContraseña.ClientID %>');
            var checkbox = document.getElementById('<%= CheckBox1.ClientID %>');

            if (checkbox.checked) {
                txtBox1.removeAttribute('disabled');
                txtBox.removeAttribute('disabled');
            } else {
                txtBox1.disabled = true;
                txtBox.disabled = true;
            }
        }
    </script>--%>


    <script type="text/javascript">
        function printDesc() {
            window.open('/printReports/DescarteReporte.aspx', '_blank');
        }
    </script>



    <script type="text/javascript">
        function FUNbuscarActivo1(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=buscarActivo1.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">
        function FUNbuscarActivo2(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=buscarActivo2.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">
        function FUNbuscarActivo3(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=buscarActivo3.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">
        function FUNbuscarActivo4(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=buscarActivo4.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">
        function FUNbuscarActivo5(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=buscarActivo5.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">
        function FUNBuscarText(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=BtnBuscarActivosAC.ClientID%>").click();
            }
        }
    </script>

    <h2 class="text-center">Descarte de Equipos</h2>
    <hr />

    <div class="container">
        <div class="col-22">
            <div class="input-group">
                <asp:TextBox
                    ID="TxtBuscActivo2"
                    runat="server"
                    onkeypress="return FUNBuscarText(event)"
                    placeholder="Buscar.."
                    CssClass="form-control">
                </asp:TextBox>
                <span class="input-group-btn">
                    <asp:Button
                        ID="BtnBuscarActivosAC"
                        runat="server"
                        CssClass="btn btn-default"
                        Text="Buscar" />
                </span>
            </div>
        </div>
    </div>

    <p></p>

    <div class="">
        <div class="row user-infos cyruxx">
            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        <h3 class="panel-title">Restablecer acceso de usuario en el sistema</h3>
                    </div>
                    <div class="panel-body">
                        <div class="row">



                            <div class="container " style="text-align: center">
                                <ab><asp:Label ID="MsjConteo" runat="server" Text="Label"></asp:Label></ab>
                                &nbsp;
    <asp:Label ID="txtcodigo" runat="server" Text="Label"></asp:Label>&nbsp;
    <ab><asp:Label ID="MSJConteo2" runat="server" Text="Label"></asp:Label></ab>
                            </div>
                            <p></p>
                            <div id="AlertaDIV" runat="server">
                                <div class="alert alert-warning">
                                    <a href="#" class="close" data-dismiss="alert">&times;</a>
                                    <strong>Alerta!</strong>
                                    <af id="sjServert" runat="server"></af>
                                </div>
                            </div>
                            <div id="AlertaCorrectoDIV" runat="server">
                                <div class="alert alert-success">
                                    <a href="#" class="close" data-dismiss="alert">&times;</a>
                                    <strong>Mensaje!</strong>
                                    <af id="AlertaAFcorrecto" runat="server"></af>
                                </div>
                            </div>
                            <div id="AlertaErrorDIV" runat="server">
                                <div class="alert alert-danger">
                                    <a href="#" class="close" data-dismiss="alert">&times;</a>
                                    <strong>Error!</strong>
                                    <af id="AlertaAFError" runat="server"></af>
                                </div>
                            </div>
                            <p></p>
                            <div class="auto-style22">
                                <asp:CheckBox ID="CheckBoxDescarte" runat="server" Text="Descarte" />
                                <asp:CheckBox ID="CheckBoxVenta" runat="server" Text="Venta" />
                            </div>

                            <table class="auto-style20">
                                <tr>
                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="btnnuevo" runat="server" CssClass="btn btn-success" Style="margin-right: 0" Text="Nuevo" Width="131px" />
                                    </td>

                                    <%--OnClientClick="printEVAlu();"--%>
                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="tbnguardar" runat="server" CssClass="btn btn-success" Enabled="False" Style="margin-right: 0" Text="Registrar" Width="131px" />
                                    </td>

                                    <%-- <td style="width: 135px; height: 36px;">
                <asp:Button ID="btneditar" runat="server" CssClass="btn btn-warning" Enabled="False" Style="margin-right: 0" Text="Modificar" Width="131px" />
            </td>--%>

                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="btnPopup" runat="server" CssClass="btn btn-danger" Enabled="False" Text="Imprimir" Width="131px" />
                                    </td>

                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-danger" Text="Cancelar" Visible="False" Width="131px" />
                                    </td>

                                </tr>
                            </table>
                            <table class="auto-style17" runat="server" id="tablacontrol">
                                <tr runat="server" id="linea1">

                                    <td class="auto-style7">Activo:</td>
                                    <td class="auto-style10">

                                        <asp:TextBox ID="activo1" runat="server" onkeypress="return FUNbuscarActivo1(event)" placeholder="Activo" CssClass="auto-style21" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="buscarActivo1" class="btn-warning btn btn-mini">
                   Buscar  <i class="fa fa-forward" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="limpiarActivo1" class="btn-danger btn btn-mini" Visible="False">
                     <i class="fa fa-remove" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>

                                    <td class="auto-style11">&nbsp;Descripción:&nbsp;</td>
                                    <td class="auto-style14">
                                        <asp:TextBox ID="Descripcion1" runat="server" placeholder="Descripción" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Marca:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="Marca1" runat="server" placeholder="Marca" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Serie:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="serie1" runat="server" placeholder="serie" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Modelo:&nbsp;</td>
                                    <td class="auto-style16">
                                        <asp:TextBox ID="Modelo1" runat="server" placeholder="Modelo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox></td>

                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="agregarfila1" class="btn-success btn btn-mini">
                     <i class="fa fa-plus-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                &nbsp;</td>
                                </tr>
                                <tr runat="server" id="linea2">
                                    <td class="auto-style7">Activo:</td>
                                    <td class="auto-style10">
                                        <asp:TextBox ID="activo2" runat="server" onkeypress="return FUNbuscarActivo2(event)" placeholder="Activo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="buscarActivo2" class="btn-warning btn btn-mini">
                   Buscar  <i class="fa fa-forward" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="limpiarActivo2" class="btn-danger btn btn-mini" Visible="False">
                     <i class="fa fa-remove" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>

                                    <td class="auto-style11">&nbsp;Descripción:&nbsp;</td>
                                    <td class="auto-style14">
                                        <asp:TextBox ID="Descripcion2" runat="server" placeholder="Descripción" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Marca:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="Marca2" runat="server" placeholder="Marca" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Serie:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="serie2" runat="server" placeholder="serie" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Modelo:&nbsp;</td>
                                    <td class="auto-style16">
                                        <asp:TextBox ID="Modelo2" runat="server" placeholder="Modelo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>

                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="agregarfila2" class="btn-success btn btn-mini">
                     <i class="fa fa-plus-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="elimiarfila2" class="btn-danger btn btn-mini">
                     <i class="fa fa-times-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                </tr>
                                <tr runat="server" id="linea3">
                                    <td class="auto-style7">Activo:</td>
                                    <td class="auto-style10">
                                        <asp:TextBox ID="activo3" runat="server" onkeypress="return FUNbuscarActivo3(event)" placeholder="Activo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="buscarActivo3" class="btn-warning btn btn-mini">
                   Buscar  <i class="fa fa-forward" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="limpiarActivo3" class="btn-danger btn btn-mini" Visible="False">
                     <i class="fa fa-remove" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>

                                    <td class="auto-style11">&nbsp;Descripción:&nbsp;</td>
                                    <td class="auto-style14">
                                        <asp:TextBox ID="Descripcion3" runat="server" placeholder="Descripción" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Marca:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="Marca3" runat="server" placeholder="Marca" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Serie:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="serie3" runat="server" placeholder="serie" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Modelo:&nbsp;</td>
                                    <td class="auto-style16">
                                        <asp:TextBox ID="Modelo3" runat="server" placeholder="Modelo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>

                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="agregarfila3" class="btn-success btn btn-mini">
                     <i class="fa fa-plus-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="elimiarfila3" class="btn-danger btn btn-mini">
                     <i class="fa fa-times-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                </tr>
                                <tr runat="server" id="linea4">
                                    <td class="auto-style7">Activo:</td>
                                    <td class="auto-style10">
                                        <asp:TextBox ID="activo4" runat="server" onkeypress="return FUNbuscarActivo4(event)" placeholder="Activo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="buscarActivo4" class="btn-warning btn btn-mini">
                   Buscar  <i class="fa fa-forward" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="limpiarActivo4" class="btn-danger btn btn-mini" Visible="False">
                     <i class="fa fa-remove" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>

                                    <td class="auto-style11">&nbsp;Descripción:&nbsp;</td>
                                    <td class="auto-style14">
                                        <asp:TextBox ID="Descripcion4" runat="server" placeholder="Descripción" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Marca:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="Marca4" runat="server" placeholder="Marca" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Serie:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="serie4" runat="server" placeholder="serie" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Modelo:&nbsp;</td>
                                    <td class="auto-style16">
                                        <asp:TextBox ID="Modelo4" runat="server" placeholder="Modelo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>

                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="agregarfila4" class="btn-success btn btn-mini">
                     <i class="fa fa-plus-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="elimiarfila4" class="btn-danger btn btn-mini">
                     <i class="fa fa-times-circle" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                </tr>
                                <tr runat="server" id="linea5">
                                    <td class="auto-style7">Activo:</td>
                                    <td class="auto-style10">
                                        <asp:TextBox ID="activo5" runat="server" onkeypress="return FUNbuscarActivo5(event)" placeholder="Activo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="buscarActivo5" class="btn-warning btn btn-mini">
                   Buscar  <i class="fa fa-forward" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
                <asp:LinkButton runat="server" ID="limpiarActivo5" class="btn-danger btn btn-mini" Visible="False">
                     <i class="fa fa-remove" aria-hidden="true"></i>
                </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;Descripción:&nbsp;</td>
                                    <td class="auto-style14">
                                        <asp:TextBox ID="Descripcion5" runat="server" placeholder="Descripción" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Marca:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="Marca5" runat="server" placeholder="Marca" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Serie:&nbsp;</td>
                                    <td class="auto-style15">
                                        <asp:TextBox ID="serie5" runat="server" placeholder="serie" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>
                                    <td class="auto-style13">&nbsp;Modelo:&nbsp;</td>
                                    <td class="auto-style16">
                                        <asp:TextBox ID="Modelo5" runat="server" placeholder="Modelo" CssClass="auto-style9" Height="37px" Width="120px"></asp:TextBox>
                                    </td>

                                    <td class="auto-style11">&nbsp;
                   <asp:LinkButton runat="server" ID="elimiarfila5" class="btn-danger btn btn-mini">
                     <i class="fa fa-times-circle" aria-hidden="true"></i>
                   </asp:LinkButton>
                                        &nbsp;</td>
                                    <td class="auto-style11">&nbsp;
          
                &nbsp;</td>
                                </tr>

                            </table>

                            <p></p>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname" class="auto-style23"><span class="auto-style27">Jefe</span> <span class="auto-style27">del Departamento Solicitante </span></label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="jefedeparTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="auto-style26">
                                    <label for="fname" class="auto-style23"><span class="auto-style25">Revisado por el Jefe del Departamento Técnico</span></label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="jefedepartinfoTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="auto-style26">
                                    <label for="lname" class="auto-style24"><span class="auto-style25">Jefe de la Unidad Ejecutora Solicitante del Descarte</span></label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="jefedeunidadejecutoraTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">Nombre del Director Nacional / Director Institucional	</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="jefedireccionTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname"><span class="auto-style25">Fecha</span></label>
                                </div>
                                <div class="col-75">
                                    <div>
                                        <div class="form-group">
                                            <div class="input-group date">
                                                <div class="input-group-addon">
                                                    <i class="fa fa-calendar"></i>
                                                </div>
                                                <%--                  <input type="text" class="form-control pull-right" id="datepicker">--%>
                                                <asp:TextBox type="text" ID="datepicker" class="form-control" runat="server"></asp:TextBox>

                                            </div>
                                            <!-- /.input group -->
                                        </div>
                                    </div>
                                </div>

                            </div>


                            <div class="row">
                                <div class="auto-style26">
                                    <label for="fname"><span class="auto-style25">Provincia</span></label>
                                </div>
                                <div class="col-75">
                                    <asp:DropDownList ID="provincia" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlCountries" TargetControlID="provincia" PromptText="Seleccionar Provincia"
                                        PromptValue="" ServicePath="/WebService.asmx" ServiceMethod="GetProvincia" runat="server"
                                        Category="ProvinciaId" LoadingText="cargando..." />
                                </div>
                            </div>
                            <div class="row">
                                <div class="auto-style26">
                                    <label for="lname"><span class="auto-style25">Unidad Ejecutora</span></label>
                                </div>
                                <div class="col-75">
                                    <asp:DropDownList ID="TbxUnidadEjec" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlStates" TargetControlID="TbxUnidadEjec" PromptText="Seleccionar Unidad Ejecutora"
                                        PromptValue="" ServicePath="/WebService.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                        Category="ueId" ParentControlID="provincia" LoadingText="cargando..." />
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname"><span class="auto-style25">Departamento o Sección</span></label>
                                </div>
                                <div class="col-75">
                                    <asp:DropDownList ID="Departamentocbx" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlCities" TargetControlID="Departamentocbx" PromptText="Seleccionar Departamento"
                                        PromptValue="" ServicePath="/WebService.asmx" ServiceMethod="Getdepartamento" runat="server"
                                        Category="departamentoId" ParentControlID="TbxUnidadEjec" LoadingText="cargando..." />
                                </div>
                            </div>


                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- jQuery 3 -->
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>

</asp:Content>
