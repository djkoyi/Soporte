<%@ Page Title="" Language="vb" EnableEventValidation="false" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ConsultaActivos.aspx.vb" Inherits="SoporteVersion_2.ConsultaActivos" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div>


        <script type="text/javascript">
            function FUNBuscarText(e) {
                if (e.keyCode == 13) {
                    document.getElementById("<%=btnSelCliente.ClientID%>").click();
                }
            }
        </script>

        <script type="text/javascript">
            function FUNBuscar1Text(e) {
                if (e.keyCode == 13) {
                    document.getElementById("<%=btnSelCliente1.ClientID%>").click();
                }
            }
        </script>

        <div class="row">

            <h2 class="text-center">Consulta y Edición de Activos</h2>
            <hr />

            <div class="col-md-6">
                <h3>
                    <asp:Label ID="lblInfo" runat="server" /></h3>
            </div>
            <div class="row">
                <div class="col-md-6 col-md-offset-3" style="left: 0px; top: 0px">
                    <div class="input-group">
                        <asp:TextBox
                            ID="txtCliente"
                            runat="server"
                            onkeypress="return FUNBuscarText(event)"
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
                </div>
            </div>
            <p></p>
            <div class="row">
                <div class="col-md-6 col-md-offset-3">
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            Busqueda Personalizada<p></p>
                            <div class="panel-body">
                                Descripción
        <p></p>
                                <asp:TextBox
                                    ID="txtCliente2"
                                    runat="server"
                                    onkeypress="return FUNBuscar1Text(event)"
                                    placeholder="Descripción.."
                                    CssClass="form-control"></asp:TextBox>
                                <%--      <div class="input-group">
                        <asp:TextBox
                            ID="txtCliente2"
                            runat="server"
                            onkeypress="return FUNBuscar1Text(event)"
                            placeholder="Descripción.."
                            CssClass="form-control"></asp:TextBox>
                         <asp:TextBox
                            ID="txtCliente3"
                            runat="server"
                            onkeypress="return FUNBuscar1Text(event)"
                            placeholder="Unidad Ejecutora.."
                            CssClass="form-control"></asp:TextBox>
                        <span class="input-group-btn">
                            <asp:Button
                                ID="btnSelCliente1"
                                runat="server"
                                CssClass="btn btn-default"
                                Text="Buscar" />
                        </span>
                    </div>--%>
                                <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
                                </cc1:ToolkitScriptManager>
                                Provincia:                
                            <asp:DropDownList ID="provincia" CssClass="form-control" runat="server">
                            </asp:DropDownList>
                                <cc1:CascadingDropDown ID="cdlCountries" TargetControlID="provincia" PromptText="Seleccionar Provincia"
                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetProvincia" runat="server"
                                    Category="ProvinciaId" LoadingText="cargando..." />
                                Unidad Ejecutora:
                                  <asp:DropDownList ID="TbxUnidadEjec" CssClass="form-control" runat="server">
                                  </asp:DropDownList>
                                <cc1:CascadingDropDown ID="cdlStates" TargetControlID="TbxUnidadEjec" PromptText="Seleccionar Unidad Ejecutora"
                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                    Category="ueId" ParentControlID="provincia" LoadingText="cargando..." />
                                Departamento o Sección:
                                                <asp:DropDownList ID="Departamentocbx" CssClass="form-control" runat="server">
                                                </asp:DropDownList>
                                <cc1:CascadingDropDown ID="cdlCities" TargetControlID="Departamentocbx" PromptText="Seleccionar Departamento"
                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="Getdepartamento" runat="server"
                                    Category="departamentoId" ParentControlID="TbxUnidadEjec" LoadingText="cargando..." />
                                <p></p>
                                <asp:Button
                                    ID="btnSelCliente1"
                                    runat="server"
                                    CssClass="col-md-12 btn btn-primary btn btn-block"
                                    Text="Buscar" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <p></p>
        <asp:ListView ID="ListView_Clientes" runat="server"
            DataKeyNames="activo"
            DataSourceID="SqlDataSource1"
            OnItemInserted="ListView_Clientes_ItemInserted"
            OnItemUpdated="ListView_Clientes_ItemUpdated"
            OnItemDeleted="ListView_Clientes_ItemDeleted"
            OnItemEditing="ListView_Clientes_ItemEditing"
            OnItemCanceling="ListView_Clientes_ItemCanceling">

            <%-- Plantilla del contenedor del listview --%>
            <LayoutTemplate>
                <table id="itemPlaceholderContainer" runat="server" border="0" class="table table-hover table-bordered table-condensed">
                    <tr runat="server">
                        <th style="background-color: #337ab7; color: white; width: 200px;" runat="server"></th>
                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">activo</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">descripción</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">marca</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">modelo</th>
                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">serie</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">estado</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">fecha de instalación</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">fecha de adquisición</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">provincia</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">unidad Ejecutora</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">Departamento</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">Sistema Operativo</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">observaciones</th>
                        <th style="background-color: #337ab7; color: white;" runat="server">Registro</th>
                    </tr>
                    <tr id="itemPlaceholder" runat="server">
                    </tr>
                </table>
            </LayoutTemplate>

            <%-- Plantilla para las lineas de detalle del listview --%>
            <ItemTemplate>
                <tr>
                    <td style="none">
                        <asp:Button ID="DeleteButton" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger"
                            OnClientClick="return confirm('¿Seguro que quiere eliminar el cliente?');" Enabled="False" Visible="False" />
                        <asp:Button ID="EditButton" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-info" />
                    </td>
                    <td>
                        <asp:Label ID="CustomerIDLabel" runat="server" Text='<%# Eval("activo")%>' />
                    </td>
                    <td>
                        <asp:Label ID="CompanyNameLabel" runat="server" Text='<%# Eval("descripcion")%>' />
                    </td>
                    <td>
                        <asp:Label ID="ContactNameLabel" runat="server" Text='<%# Eval("marca")%>' />
                    </td>
                    <td>
                        <asp:Label ID="PhoneLabel" runat="server" Text='<%# Eval("modelo")%>' />
                    </td>
                    <td>
                        <asp:Label ID="CountryLabel" runat="server" Text='<%# Eval("serie")%>' />
                    </td>

                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("estado")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("fecha_instalacion", "{0:dd MMM yyyy}")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("fecha_adquisicion", "{0:dd MMM yyyy}")%>' />
                    </td>
                    <%--     , "{0:dd MMM yyyy}"--%>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("provincia")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("unidadpertenece")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("pertenecepartamento")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text='<%# Eval("SistemOperativo")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label8" runat="server" Text='<%# Eval("observaciones")%>' />
                    </td>
                    <td>
                        <asp:Label ID="Label9" runat="server" Text='<%# Eval("UserID")%>' />
                    </td>
                </tr>
            </ItemTemplate>

            <%-- Plantilla para la edición de un registro--%>
            <EditItemTemplate>
                <tr>
                    <td style="background-color: #ffffcc;">
                        <asp:Button ID="UpdateButton" runat="server" CommandName="Update" Text="Actualizar" CssClass="btn btn-success"
                            OnClientClick="return confirm('¿Seguro que quiere modificar los datos del cliente?');" />
                        <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-default" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="activoTextBox" Width="100%" runat="server" Text='<%# Bind("activo")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="descripcionTextBox" Width="100%" runat="server" Text='<%# Bind("descripcion")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="marcaTextBox" Width="100%" runat="server" Text='<%# Bind("marca")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxmodelo" Width="100%" runat="server" Text='<%# Bind("modelo")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxserie" Width="100%" runat="server" Text='<%# Bind("serie")%>' CssClass="form-control" />
                    </td>

                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxestado" Width="100%" runat="server" Text='<%# Bind("estado")%>' CssClass="form-control" />
                    </td>

                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxfecha_instalacion" Width="100%" runat="server" Text='<%# Bind("fecha_instalacion")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxfecha_adquisicion" Width="100%" runat="server" Text='<%# Bind("fecha_adquisicion")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxprovincia" Width="100%" runat="server" Text='<%# Bind("provincia")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxunidadpertenece" Width="100%" runat="server" Text='<%# Bind("unidadpertenece")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxpertenecepartamento" Width="100%" runat="server" Text='<%# Bind("pertenecepartamento")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxSistemOperativo" Width="100%" runat="server" Text='<%# Bind("SistemOperativo")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBoxobservaciones" Width="100%" runat="server" Text='<%# Bind("observaciones")%>' CssClass="form-control" />
                    </td>
                    <td style="background-color: #ffffcc;">
                        <asp:TextBox ID="TextBox1" Width="100%" runat="server" Text='<%# Bind("UserID")%>' CssClass="form-control" />
                    </td>
                </tr>
            </EditItemTemplate>

            <%-- Plantilla para cuando no se devuelven registros --%>
            <EmptyDataTemplate>
                <tr>
                    <td colspan="6" style="color: red; border: 1px solid black;">¡No hay clientes almacenados!</td>
                </tr>
            </EmptyDataTemplate>

            <%-- Plantilla para la inserción de un nuevo registro --%>
            <%--<InsertItemTemplate>
                <tr>
                    <td style="background-color: white;" colspan="6">
                        <h3>Agregar nuevo cliente:</h3>
                    </td>
                </tr>
                <tr style="border: 2px solid black; background-color: #c8dfe5;">
                    <td style="background-color: #d8f2f9;">
                        <asp:Button ID="InsertButton" runat="server" CommandName="Insert" Text="Grabar" CssClass="btn btn-success"
                            OnClientClick="return confirm('¿Confirma el nuevo cliente?');" />
                        <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-default" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="activoTextBox" Width="100%" runat="server" Text='<%# Bind("activo")%>'
                            CssClass="form-control" placeholder="activo" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="descripcionTextBox" Width="100%" runat="server" Text='<%# Bind("descripcion")%>'
                            CssClass="form-control" placeholder="descripcion" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="marcaTextBox" Width="100%" runat="server" Text='<%# Bind("marca")%>'
                            CssClass="form-control" placeholder="marca" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxmodelo" Width="100%" runat="server" Text='<%# Bind("modelo")%>'
                            CssClass="form-control" placeholder="modelo" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxserie" Width="100%" runat="server" Text='<%# Bind("serie")%>'
                            CssClass="form-control" placeholder="serie" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxestado" Width="100%" runat="server" Text='<%# Bind("estado")%>'
                            CssClass="form-control" placeholder="estado" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxfecha_instalacion" Width="100%" runat="server" Text='<%# Bind("fecha_instalacion")%>'
                            CssClass="form-control" placeholder="fecha de instalacion" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxfecha_adquisicion" Width="100%" runat="server" Text='<%# Bind("fecha_adquisicion")%>'
                            CssClass="form-control" placeholder="fecha de adquisicion" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxprovincia" Width="100%" runat="server" Text='<%# Bind("provincia")%>'
                            CssClass="form-control" placeholder="provincia" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxunidadpertenece" Width="100%" runat="server" Text='<%# Bind("unidadpertenece")%>'
                            CssClass="form-control" placeholder="Unidad Ejecutora" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxpertenecepartamento" Width="100%" runat="server" Text='<%# Bind("pertenecepartamento")%>'
                            CssClass="form-control" placeholder="Departamento" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxSistemOperativo" Width="100%" runat="server" Text='<%# Bind("SistemOperativo")%>'
                            CssClass="form-control" placeholder="Sistema Operativo" />
                    </td>
                    <td style="background-color: #d8f2f9;">
                        <asp:TextBox ID="TextBoxobservaciones" Width="100%" runat="server" Text='<%# Bind("observaciones")%>'
                            CssClass="form-control" placeholder="observaciones" />
                    </td>
                </tr>
            </InsertItemTemplate>--%>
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
            SelectCommand="SELECT a.activo
      ,a.descripcion
      ,a.marca
      ,a.modelo
      ,a.serie
      ,a.estado
      ,a.fecha_instalacion
      ,a.fecha_adquisicion
      ,b.provincia
      ,c.ue as unidadpertenece
      ,d.departamento as pertenecepartamento
      ,a.SistemOperativo
      ,a.observaciones
      ,a.UserID
  FROM equipo as a
  left join Provincia as b 
		On a.Provincia = b.Provincia
		left join UnidadEjecutora as c 
	On c.ue = a.unidadpertenece
	 left join departamento as d
		On a.pertenecepartamento = d.departamento
            "
            UpdateCommand="SP_UPDATE_Activos"
            UpdateCommandType="StoredProcedure">
            <UpdateParameters>
                <asp:Parameter Name="activo" Type="String" />
                <asp:Parameter Name="descripcion" Type="String" />
                <asp:Parameter Name="marca" Type="String" />
                <asp:Parameter Name="serie" Type="String" />
                <asp:Parameter Name="estado" Type="String" />
                <asp:Parameter Name="fecha_instalacion" Type="DateTime" />
                <asp:Parameter Name="fecha_adquisicion" Type="DateTime" />
                <asp:Parameter Name="provincia" Type="String" />
                <asp:Parameter Name="unidadpertenece" Type="String" />
                <asp:Parameter Name="pertenecepartamento" Type="String" />
                <asp:Parameter Name="SistemOperativo" Type="String" />
                <asp:Parameter Name="observaciones" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

    </div>

</asp:Content>
