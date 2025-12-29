<%@ Page Title="" Language="vb" EnableEventValidation="false" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="adminActivos.aspx.vb" Inherits="SoporteVersion_2.adminActivos" %>
<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script type="text/javascript">
        function EnterEvent(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=BtnBuscarActivosACT.ClientID%>").click();
            }
        }
    </script>
    <script type="text/javascript">

        function llamarServidor() {
            __doPostBack("MiFuncion", "");
        }
    </script>
    <script type="text/javascript">

        function url() {
            hidden = open('/printReports/ExportRecords.aspx');
        }
    </script>
    <div class="">
        <div class="row user-infos cyruxx">
            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        <h3 class="panel-title">Evaluación Técnica</h3>
                    </div>
                    <div class="panel-body">
                        <div class="row">





                            <table>
                                <tr>
                                    <td>
                                        <asp:TextBox ID="TxtBuscActivo2" runat="server" onkeypress="return EnterEvent(event)" placeholder="Buscar.." CssClass="form-control" Width="219px"></asp:TextBox>

                                    <td>

                                        <asp:Button runat="server" CssClass="auto-style9fa fa-search btn btn-success" type="submit" ID="BtnBuscarActivosACT" Text="Buscar" Width="131px"></asp:Button></td>
                                </tr>
                            </table>
                            <p></p>
                            <table>
                                <tr>
                                    <td>
                                        <asp:Button ID="btnnuevo" runat="server" CssClass="btn btn-success" Style="margin-right: 0" Text="Nuevo" Width="131px" />
                                    </td>
                                    <td>
                                        <asp:Button ID="tbnguardar" runat="server" CssClass="btn btn-success" Enabled="False" Style="margin-right: 0" Text="Agregar" Width="131px" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btneditar" runat="server" CssClass="btn btn-warning" Enabled="False" Style="margin-right: 0" Text="Modificar" Width="131px" />
                                    </td>
                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="btnPopup" runat="server" OnClientClick="url()" CssClass="btn btn-danger" Enabled="False" Text="Imprimir Activo" Width="131px" />
                                    </td>
                                    <td style="width: 135px; height: 36px;">
                                        <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-danger" Text="Cancelar" Visible="False" Width="131px" />
                                    </td>
                                </tr>
                            </table>
                            <p></p>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">activo</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="txtactivo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Descripción</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="cbodexcrip" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">Marca</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="txtmarca" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Modelo</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="txtmodelo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Serie</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="txtserie" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">Estado</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="cboestado" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">fecha de instalación</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="dateinsta" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Fecha de Adquisición</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="dateadqui" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">provincia</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="CBcodigoprovin" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Unidad Ejecutora</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="cbositioo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="fname">Departamento</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="cbodepartamento" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">Sistema Operativo</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="SOSELECT" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-25">
                                    <label for="lname">Observaciones</label>
                                </div>
                                <div class="col-75">
                                    <asp:TextBox ID="txtobservacion" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>


                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


</asp:Content>
