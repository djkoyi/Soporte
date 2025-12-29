<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ConsultaEvaluacion.aspx.vb" Inherits="SoporteVersion_2.ConsultaEvaluacion" %>

<%@ Register Assembly="DevExpress.Web.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div>
        <script>
            function valida(e) {
                tecla = (document.all) ? e.keyCode : e.which;

                //Tecla de retroceso para borrar, siempre la permite
                if (tecla == 8) {
                    return true;
                }

                // Patron de entrada, en este caso solo acepta numeros
                patron = /[0-9]/;
                tecla_final = String.fromCharCode(tecla);
                return patron.test(tecla_final);
            }
        </script>

        <script type="text/javascript">
            function FUNBuscarText(e) {
                if (e.keyCode == 13) {
                    document.getElementById("<%=btnSelCliente.ClientID%>").click();
                }
            }
        </script>

        <div class="user-infos cyruxx">
            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        <h3 class="panel-title">Consulta Evaluaciones</h3>
                        ID de Tramite: 
                    <asp:Label ID="REGISTROConfir" runat="server" Text="Label"></asp:Label>
                    </div>
                    <div runat="server">
                        <div class="row">
                            <h2 class="text-center">Consulta Evaluaciones</h2>
                            <a id="UsuarioL" runat="server"></a>
                            <hr />
                            <div class="col-xs-12">
                                <div class="well text-center">
                                    <div class="input-group">

                                        <asp:TextBox
                                            ID="txtCliente"
                                            runat="server"
                                            onkeypress="return valida(event)"
                                            placeholder="Buscar.."
                                            CssClass="form-control"></asp:TextBox>
                                        <span class="input-group-btn">
                                            <asp:Button
                                                ID="btnSelCliente"
                                                runat="server"
                                                CssClass="btn btn-default"
                                                Text="Buscar" />
                                        </span>
                                    </div>
                                    <p></p>
                                    <button type="button" class="btn btn-sky text-uppercase  btn btn-danger" data-toggle="modal" data-target="#myModal">Imprimir</button>
                                </div>
                            </div>
                        </div>
                        <asp:ListView ID="ListView_Clientes" runat="server"
                            DataKeyNames="numero"
                            DataSourceID="SqlDataSource1">
                            <%-- Plantilla del contenedor del listview --%>
                            <LayoutTemplate>
                                <table id="itemPlaceholderContainer" runat="server" border="0" class="table table-hover table-bordered table-condensed">
                                    <tr runat="server">
                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Código</th>
                                        <th style="background-color: #337ab7; color: white;" runat="server">Provincia</th>
                                        <th style="background-color: #337ab7; color: white;" runat="server">Unidad Ejecutora</th>
                                        <th style="background-color: #337ab7; color: white;" runat="server">Departamento</th>
                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Fecha</th>
                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">UserID</th>
                                    </tr>
                                    <tr id="itemPlaceholder" runat="server">
                                    </tr>
                                </table>
                            </LayoutTemplate>
                            <%-- Plantilla para las lineas de detalle del listview --%>
                            <ItemTemplate>
                                <tr>
                                    <td>
                                        <asp:Label ID="CustomerIDLabel" runat="server" Text='<%# Eval("numero")%>' />
                                    </td>
                                    <td>
                                        <asp:Label ID="CompanyNameLabel" runat="server" Text='<%# Eval("provincia")%>' />
                                    </td>
                                    <td>
                                        <asp:Label ID="ContactNameLabel" runat="server" Text='<%# Eval("ue")%>' />
                                    </td>
                                    <td>
                                        <asp:Label ID="PhoneLabel" runat="server" Text='<%# Eval("departamento")%>' />
                                    </td>
                                    <td>
                                        <asp:Label ID="CountryLabel" runat="server" Text='<%# Eval("fecha", "{0:dd MMM yyyy}")%>' />
                                    </td>
                                    <td>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("UserID")%>' />
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <%-- Plantilla para cuando no se devuelven registros --%>
                            <EmptyDataTemplate>
                                <tr>
                                    <td colspan="6" style="color: red; border: 1px solid black;">¡No hay Registros almacenados!</td>
                                </tr>
                            </EmptyDataTemplate>
                        </asp:ListView>
                        <%-- Control de �ginas y totalizador de registros --%>
                        <div style="width: 100%;">
                            <asp:DataPager ID="Paginado" runat="server" PagedControlID="ListView_Clientes">
                                <Fields>
                                    <asp:NextPreviousPagerField ButtonType="link"
                                        FirstPageText="Primera Pág."
                                        ShowFirstPageButton="true"
                                        ShowNextPageButton="false"
                                        ShowPreviousPageButton="true"
                                        ButtonCssClass="btn btn-default" />
                                    <asp:NumericPagerField ButtonCount="10" CurrentPageLabelCssClass="label label-warning" />
                                    <asp:NextPreviousPagerField ButtonType="link"
                                        LastPageText="Última pág."
                                        ShowLastPageButton="true"
                                        ShowNextPageButton="true"
                                        ShowPreviousPageButton="false"
                                        ButtonCssClass="btn btn-default" />
                                    <asp:TemplatePagerField>
                                        <PagerTemplate>
                                            <span style="float: right;">Filas: <span class="label label-warning" style="font-size: 15px;"><%# Container.StartRowIndex + 1 %>
                                            </span>a <span class="label label-warning" style="font-size: 15px;">
                                                <%# If((Container.StartRowIndex + Container.PageSize) > Container.TotalRowCount, Container.TotalRowCount, (Container.StartRowIndex + Container.PageSize))%></span> - 
                                <b>Total Activos:</b> <span class="label label-warning" style="font-size: 15px;"><%# Container.TotalRowCount %></span>
                                            </span>
                                        </PagerTemplate>
                                    </asp:TemplatePagerField>
                                </Fields>
                            </asp:DataPager>
                        </div>
                        <%-- Control SQL-data-source para gestionar la tabla --%>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:default %>"
                            SelectCommand="sp_Consulta_evaluaciones_Imprimir" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modal-default">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" onclick="limpiarMODAL();" aria-label="Close">
                        <span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title">Impresión de Detalle de Activo</h4>
                </div>
                <div class="modal-body">
                    Ingrese el numero de activo:
                    <asp:TextBox ID="ActivoImpresion" CssClass="form-control" runat="server"></asp:TextBox>
                </div>
                <div class="modal-footer">
                    <button type="button" onclick="limpiarMODAL();" class="btn btn-default pull-left" data-dismiss="modal">Salir</button>
                    <%--         <button type="button" class="btn btn-primary">Imprimir</button>--%>
                    <asp:Button ID="Imprimir" class="btn btn-primary" runat="server" Text="Registrar" />
                    <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#myModal">Imprimir</button>

                </div>
            </div>
            <!-- /.modal-content -->
        </div>
        <!-- /.modal-dialog -->
    </div>
    <div id="myModal" class="modal fade" role="dialog">
        <div class="modal-dialog modal-lg">

            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Impresión de Detalle de Activo</h4>
                </div>
                <div class="modal-body">

                   <%--   <object width="100%" height="400px" frameborder="0" type="application/pdf" data="/printReports/busqueda/ImpresionEvaluacionTecConsulta.aspx">
                        <p>Se ha producido un error en la consulta, intente nuevamente si repite contacte al soporte técnico del sitio.</p>
                    </object>--%>
                       <iframe width="100%" height="400px" class="responsive-iframe" src="/printReports/busqueda/ImpresionEvaluacionTecConsulta.aspx"></iframe>                    
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Salir</button>
                    </div>
                </div>

            </div>
        </div>
    </div>
    <script src="/js/jquery3.3.1.min.js"></script>
    <style>
        .modal-header, at .close {
            background-color: #00a65a;
            color: white !important;
            text-align: center;
            font-size: 30px;
        }
        .ap {
            background-color: #f39c12;
            color: white !important;
            text-align: center;
            font-size: 30px;
        }
        .modal-footer {
            background-color: #f9f9f9;
        }
    </style>
</asp:Content>