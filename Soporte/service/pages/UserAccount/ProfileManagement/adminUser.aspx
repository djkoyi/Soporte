<%@ Page Title="" EnableEventValidation="false" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="adminUser.aspx.vb" Inherits="SoporteVersion_2.adminUser" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        input[type=text] {
            width: 100%;
            box-sizing: border-box;
            border: 2px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
            background-color: white;
            background-image: url('searchicon.png');
            background-position: 10px 10px;
            background-repeat: no-repeat;
            padding: 12px 20px 12px 40px;
        }

        .auto-style2 {
            text-align: center;
            font-size: small;
        }

        .auto-style5 {
            text-align: center;
        }
        .auto-style6 {
            text-align: center;
            font-size: small;
            width: 792px;
        }
    </style>
    <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </cc1:ToolkitScriptManager>
    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <div class="tab" role="tabpanel">
                    <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="20px">
                        <Items>
                            <asp:MenuItem Text="Asignación de datos de Usuarios" Value="0"></asp:MenuItem>
                            <asp:MenuItem Text="Listado de Usuarios" Value="1"></asp:MenuItem>
                            <asp:MenuItem Text="Creación de Perfil de Usuario" Value="2"></asp:MenuItem>
                        </Items>

                        <StaticHoverStyle CssClass="tab-pane" />

                        <StaticMenuStyle CssClass="nav nav-tabs" />

                        <StaticSelectedStyle CssClass="nav nav-pills" />

                    </asp:Menu>
                </div>
            </div>
        </div>
    </div>


    <asp:MultiView ID="MultiView1" runat="server" ActiveViewIndex="0">
        <asp:View ID="Tab1" runat="server">

            <div class="container">
                <div class="row">
                    <div class="col-md-8">
                        <div class="tab" role="tabpanel">
                            <asp:Menu ID="Menu3" runat="server" Orientation="Horizontal" StaticSubMenuIndent="20px">
                                <Items>
                                    <asp:MenuItem Text="Crear Perfil" Value="0"></asp:MenuItem>
                                    <asp:MenuItem Text="Editar Perfil" Value="1"></asp:MenuItem>
                                </Items>

                                <StaticHoverStyle CssClass="tab-pane" />

                                <StaticMenuStyle CssClass="nav nav-tabs" />

                                <StaticSelectedStyle CssClass="nav nav-pills" />

                            </asp:Menu>
                        </div>
                    </div>
                </div>
            </div>

            <%--            <asp:Menu ID="Menu3" runat="server" Orientation="Horizontal" RenderingMode="Table"
                CssClass="tab col s3" StaticSubMenuIndent="10px" BackColor="#F7F6F3" DynamicHorizontalOffset="2" Font-Names="Verdana"
                Font-Size="15PX" ForeColor="#7C6F57">
                <DynamicHoverStyle BackColor="#7C6F57" ForeColor="White" />
                <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
                <DynamicMenuStyle BackColor="#FFFFFF" />
                <DynamicSelectedStyle BackColor="#FFFFFF" />
                <DynamicItemTemplate>
                    <%# Eval("Text") %>
                </DynamicItemTemplate>
                <Items>
                    <asp:MenuItem Text="Crear Perfil" Value="0"></asp:MenuItem>
                    <asp:MenuItem Text="Editar Perfil" Value="1"></asp:MenuItem>
                </Items>
                <StaticHoverStyle BackColor="#7C6F57" ForeColor="White" />
                <StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
                <StaticSelectedStyle BackColor="#F7F1E1" />
            </asp:Menu>
            --%>



            <asp:MultiView ID="MultiView3" runat="server" ActiveViewIndex="0">
                <asp:View ID="View3" runat="server">
                    <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
                        <div class="row user-infos cyruxx">
                            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                                <div class="panel panel-primary">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">Información de Usuario</h3>
                                    </div>
                                    <div class="panel-body">
                                        <div class="panel panel-primary">


                                            <div class="auto-style2">
                                                <span>&nbsp;</span><h1 runat="server" class="h3 mb-3 font-weight-normal text-uppercase text-center text-info" id="Condicion">&nbsp;</h1>
                                            </div>
                                            <%--                                            <div class="text-center mb-4">
                                                &nbsp;<h1 class="auto-style3"><strong>Servidor Soporte Técnico Veraguas</strong></h1>
                                            </div>--%>
                                            <div id="AlertaDIV" runat="server">
                                                <div class="alert alert-warning">
                                                    <a runat="server" id="alertCloset" href="#" class="close" data-dismiss="alert">&times;</a>
                                                    <strong>Alerta!</strong>
                                                    <af id="sjServert" runat="server"></af>
                                                </div>
                                            </div>
                                            <div id="AlertaCorrectoDIV" runat="server">
                                                <div class="alert alert-success">
                                                    <a runat="server" id="CorrectoCloset" class="close" data-dismiss="alert">&times;</a>
                                                    <strong>Mensaje!</strong>
                                                    <af id="AlertaAFcorrecto" runat="server"></af>
                                                </div>
                                            </div>
                                            <div id="AlertaErrorDIV" runat="server">
                                                <div class="alert alert-danger">
                                                    <a runat="server" id="ErrorCloset" href="#" class="close" data-dismiss="alert">&times;</a>
                                                    <strong>Error!</strong>
                                                    <af id="AlertaAFError" runat="server"></af>
                                                </div>
                                            </div>
                                            <%--<p runat="server" id="etiquietaG">Datos Generales:</p>--%>
                                            <div class="form-group">
                                                <div>
                                                    <table runat="server" class="center-block" id="VerificacionUsuario">
                                                        <tr>
                                                            <td>
                                                                <asp:TextBox ID="UserName" runat="server" placeholder="Usuario" CssClass="form-control"></asp:TextBox>
                                                            </td>
                                                            <td>
                                                                <asp:Button ID="Button1" runat="server" Text="Verificar" class="btn btn-info btn-block" />
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <p style="color: Red">
                                                        &nbsp;
                                                    </p>
                                                </div>
                                            </div>
                                            <asp:Panel ID="Panel1" runat="server">
                                                <div class="form-group">
                                                    <asp:DropDownList ID="provincia" CssClass="form-control" runat="server">
                                                    </asp:DropDownList>
                                                    <cc1:CascadingDropDown ID="cdlCountries" TargetControlID="provincia" PromptText="Seleccionar Provincia"
                                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetProvincia" runat="server"
                                                        Category="ProvinciaId" LoadingText="cargando..." />
                                                </div>
                                                <div class="form-group">
                                                    <asp:DropDownList ID="TbxUnidadEjec" CssClass="form-control" runat="server">
                                                    </asp:DropDownList>
                                                    <cc1:CascadingDropDown ID="cdlStates" TargetControlID="TbxUnidadEjec" PromptText="Seleccionar Unidad Ejecutora"
                                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                                        Category="ueId" ParentControlID="provincia" LoadingText="cargando..." />

                                                </div>
                                                <div class="form-group">
                                                    <asp:TextBox ID="NombreCompleto" runat="server" placeholder="Nombre Completo" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="form-group">
                                                    <h6>¡EL usuario debe validar su perfil para poder tener una contraseña!</h6>
                                                </div>
                                                <p>Seleccionar Privilegios</p>
                                                <div class="form-group">
                                                    <asp:DropDownList ID="Privilegios" placeholder="Privilegios" CssClass="form-control" runat="server">
                                                        <asp:ListItem>Administrador</asp:ListItem>
                                                        <asp:ListItem>Usuario</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                <p></p>
                                                <asp:Button ID="LoginButton" runat="server" Text="Validar Usuario" AutoPostBack="True" CssClass="btn btn-lg btn-primary btn-block" />
                                                <p></p>
                                            </asp:Panel>
                                            <asp:Panel ID="Panel2" runat="server">
                                                &nbsp;<h1 runat="server" class="h3 mb-3 font-weight-normal text-uppercase text-center text-info" id="BienvenidaMensaje"><strong></strong></h1>
                                            </asp:Panel>


                                            <h1 runat="server" class="h3 mb-3 font-weight-normal text-uppercase text-center text-info" id="H1ERROR"><strong></strong></h1>
                                            <table runat="server" class="auto-style2" id="Table8">
                                                <tr>
                                                    <td>

                                                        <asp:Button ID="btnSalir" runat="server" Text="Salir" AutoPostBack="True" CssClass="btn btn-lg btn-primary btn-block" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:View>
                <asp:View ID="View4" runat="server">
                    <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
                        <div class="user-infos cyruxx">
                            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                                <div class="panel panel-primary">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">Editar Perfil de Usuario</h3>
                                    </div>
                                    <div class="panel-body">

                                        <div class="col-md-12">
                                            <div class="center-block">
                                                <asp:TextBox ID="ConsultarDatosText" runat="server" placeholder="Usuario" CssClass="form-control"></asp:TextBox>

                                                <!-- Search Button -->
                                               <asp:Button ID="BuscarUserList" runat="server" Text="Buscar" AutoPostBack="True" CssClass="btn btn-info  btn-sm pink  " />
                                            </div>
                                        </div>

                       
			
                                        <div class="row">

                                            <hr />
                                            Detalle de Información de Usuarios!<hr />

                                            <asp:Panel ID="PanelDatosUser" runat="server">
                                                <div class="form-group">

                                                    <asp:DropDownList ID="provinciaMenu" CssClass="form-control" runat="server">
                                                    </asp:DropDownList>
                                                    <cc1:CascadingDropDown ID="CascadingDropDown1" TargetControlID="provinciaMenu" PromptText="Seleccionar Provincia"
                                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetProvincia" runat="server"
                                                        Category="ProvinciaId" LoadingText="cargando..." />

                                                </div>
                                                <div class="form-group">

                                                    <asp:DropDownList ID="UnidadEjecMENU" CssClass="form-control" runat="server">
                                                    </asp:DropDownList>
                                                    <cc1:CascadingDropDown ID="CascadingDropDown2" TargetControlID="UnidadEjecMENU" PromptText="Seleccionar Unidad Ejecutora"
                                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                                        Category="ueId" ParentControlID="provinciaMenu" LoadingText="cargando..." />

                                                </div>
                                                <div class="form-group">
                                                    <asp:TextBox ID="DatosCompletos" runat="server" placeholder="Nombre Completo" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="form-group">
                                                    <h6>¡EL usuario debe validar su perfil para poder tener una contraseña!</h6>
                                                </div>
                                                <p>Seleccionar Privilegios</p>
                                                <div class="form-group">
                                                    <asp:DropDownList ID="Privilegios2" placeholder="Privilegios" CssClass="form-control" runat="server">
                                                        <asp:ListItem>Administrador</asp:ListItem>
                                                        <asp:ListItem>Usuario</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                <p></p>
                                                <asp:Button ID="Button2" runat="server" Text="Validar Cambios" AutoPostBack="True" CssClass="btn btn-lg btn-primary btn-block  red lighten-2" />
                                                <p></p>
                                                <asp:Button ID="Button3" runat="server" Text="Salir" AutoPostBack="True" CssClass="btn btn-lg btn-primary btn-block blue lighten-2 " />
                                            </asp:Panel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:View>
            </asp:MultiView>
        </asp:View>
        <asp:View ID="Tab2" runat="server">
            <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
                <div class="user-infos cyruxx">
                    <div class="">
                        <div class="panel panel-primary">
                            <div class="panel-heading">
                                <h3 class="panel-title">Listado de Usuarios</h3>
                            </div>
                            <div class="panel-body">
                                <div>
                                    <script type="text/javascript">
                                        function FUNBuscarText(e) {
                                            if (e.keyCode == 13) {
                                                document.getElementById("<%=btnSelCliente.ClientID%>").click();
                                            }
                                        }
                                    </script>
                                    <div class="row">
                                        <%--                                        <h2 class="text-center">Consulta de Usuarios</h2>--%>
                                        <hr />
                                        <div class="col-md-6">
                                            <h3>
                                                <asp:Label ID="lblInfo" runat="server" /></h3>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-6 col-md-offset-3">
                                                <div class="input-group">
                                                    <asp:TextBox
                                                        ID="txtCliente"
                                                        runat="server"
                                                        onkeypress="return FUNBuscarText(event)"
                                                        placeholder="Buscar por Usuario.."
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

                                    </div>
                                    <br />
                                    <div runat="server" id="Cuadro">
                                        <asp:ListView ID="ListView_Clientes" runat="server" DataKeyNames="usuario" DataSourceID="SqlDataSource1">
                                            <%-- Plantilla del contenedor del listview --%>
                                            <LayoutTemplate>
                                                <table id="itemPlaceholderContainer" runat="server" border="0" class="table table-hover table-bordered table-condensed">
                                                    <tr runat="server">
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Usuario</th>
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Nombre Completo</th>
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Privilegios</th>
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Unidad Ejecutora</th>
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Provincia</th>
                                                        <th style="background-color: #337ab7; color: white; width: 100px;" runat="server">Estado</th>
                                                    </tr>
                                                    <tr id="itemPlaceholder" runat="server">
                                                    </tr>
                                                </table>
                                            </LayoutTemplate>

                                            <%-- Plantilla para las lineas de detalle del listview --%>
                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <asp:Label ID="CustomerIDLabel" runat="server" Text='<%# Eval("usuario")%>' />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="CompanyNameLabel" runat="server" Text='<%# Eval("personal")%>' />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="ContactNameLabel" runat="server" Text='<%# Eval("privilegios")%>' />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="PhoneLabel" runat="server" Text='<%# Eval("ue")%>' />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="CountryLabel" runat="server" Text='<%# Eval("provincia")%>' />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("Estado")%>' />
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                            <%-- Plantilla para cuando no se devuelven registros --%>
                                            <EmptyDataTemplate>
                                                <tr>
                                                    <td colspan="6" style="color: red; border: 1px solid black;">¡No hay clientes almacenados!</td>
                                                </tr>
                                            </EmptyDataTemplate>
                                        </asp:ListView>
                                        <p>Control de paginas</p>
                                        <%-- Control de �ginas y totalizador de registros --%>
                                        <div style="width: 100%;">
                                            <asp:DataPager ID="Paginado" runat="server" PagedControlID="ListView_Clientes">
                                                <Fields>
                                                    <asp:NextPreviousPagerField ButtonType="link"
                                                        FirstPageText="Primera Pág."
                                                        ShowFirstPageButton="true"
                                                        ShowNextPageButton="false"
                                                        ShowPreviousPageButton="true"
                                                        ButtonCssClass="btn btn-sm blue-grey" />
                                                    <asp:NumericPagerField ButtonCount="10" CurrentPageLabelCssClass="label label-warning" />
                                                    <asp:NextPreviousPagerField ButtonType="link"
                                                        LastPageText="Última pág."
                                                        ShowLastPageButton="true"
                                                        ShowNextPageButton="true"
                                                        ShowPreviousPageButton="false"
                                                        ButtonCssClass="btn btn-sm green" />
                                                    <asp:TemplatePagerField>
                                                        <PagerTemplate>
                                                            <span style="float: right; font-size: 10px;">Filas: <span class="label label-warning" style="font-size: 10px;"><%# Container.StartRowIndex + 1 %>
                                                            </span>a <span class="label label-warning" style="font-size: 10px;">
                                                                <%# If((Container.StartRowIndex + Container.PageSize) > Container.TotalRowCount, Container.TotalRowCount, (Container.StartRowIndex + Container.PageSize))%></span> - 
                                <b>Total Activos:</b> <span class="label label-warning" style="font-size: 10px;"><%# Container.TotalRowCount %></span>
                                                            </span>
                                                        </PagerTemplate>
                                                    </asp:TemplatePagerField>
                                                </Fields>
                                            </asp:DataPager>
                                        </div>
                                        <%-- Control SQL-data-source para gestionar la tabla --%>
                                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:default %>" SelectCommand="SELECT a.usuario, a.personal, a.privilegios, c.ue, b.provincia, f.Estado FROM usuario AS a LEFT OUTER JOIN Provincia AS b ON a.provincia = b.ProvinciaId LEFT OUTER JOIN UnidadEjecutora AS c ON c.ueId = a.unidadejecutora LEFT OUTER JOIN Validacion AS f ON a.usuario = f.usuario"></asp:SqlDataSource>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </asp:View>





        <asp:View ID="Tab3" runat="server">
            <div class="container">
                <div class="row">
                    <div class="col-md-8">
                        <div class="tab" role="tabpanel">
                            <asp:Menu ID="Menu2" runat="server" Orientation="Horizontal" StaticSubMenuIndent="20px">
                                <Items>
                                    <asp:MenuItem Text="Crear Nueva Validación" Value="0"></asp:MenuItem>
                                    <asp:MenuItem Text="Restablecer Validación de Usuario" Value="1"></asp:MenuItem>
                                </Items>

                                <StaticHoverStyle CssClass="tab-pane" />

                                <StaticMenuStyle CssClass="nav nav-tabs" />

                                <StaticSelectedStyle CssClass="nav nav-pills" />

                            </asp:Menu>
                        </div>
                    </div>
                </div>
            </div>

            <%--   <asp:Menu ID="Menu2" runat="server" Orientation="Horizontal" RenderingMode="Table"
                CssClass="tab col s3" StaticSubMenuIndent="10px" BackColor="#F7F6F3" DynamicHorizontalOffset="2" Font-Names="Verdana"
                Font-Size="15PX" ForeColor="#7C6F57">
                <DynamicHoverStyle BackColor="#7C6F57" ForeColor="White" />
                <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
                <DynamicMenuStyle BackColor="#FFFFFF" />
                <DynamicSelectedStyle BackColor="#FFFFFF" />
                <DynamicItemTemplate>
                    <%# Eval("Text") %>
                </DynamicItemTemplate>
                <Items>
                    <asp:MenuItem Text="Crear Nueva Validación" Value="0"></asp:MenuItem>
                    <asp:MenuItem Text="Restablecer Validación de Usuario" Value="1"></asp:MenuItem>
                </Items>
                <StaticHoverStyle BackColor="#7C6F57" ForeColor="White" />
                <StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
                <StaticSelectedStyle BackColor="#F7F1E1" />
            </asp:Menu>--%>



            <asp:MultiView ID="MultiView2" runat="server" ActiveViewIndex="0">
                <asp:View ID="View1" runat="server">
                    <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
                        <div class="row user-infos cyruxx">
                            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                                <div class="panel panel-primary">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">Activación de Usuario en el Sistema</h3>
                                    </div>
                                    <div class="panel-body">
                                        <div class="panel-body">
                                            <div class="">

                                                <div class="text-center mb-4">

                                                    <div class="auto-style5">
                                                        <img class="" src="/imagenes/User.png" width="200" />
                                                        &nbsp;
                                                    </div>
                                                    <h1 class="h3 mb-3 font-weight-normal auto-style5 text-uppercase  text-info">ACTIVACIÓN DE USUARIOS</h1>
                                                </div>
                                                <div class="form-group">
                                                    <div class=" center-block">
                                           
                                                                    <asp:Button ID="btnNuevo" runat="server" Text="Nuevo Usuario" class="a btn btn-info blue-grey  " />
                                       
                                            <p>Nombre de Usuario a Validar:</p>   
                                                
                                                                    <asp:TextBox ID="txtbUSer" runat="server" placeholder="Usuario" CssClass="form-control" Enabled="False"></asp:TextBox>
                                               
                                                 
                                                                    <p class="MsoNormal">
                                                                        Al crear la validación del usuario final ya sea administrador o usuario, se puede activar el perfil.
                                                                    </p>
                                                
                                                                    <asp:Button ID="btnGuardar" CssClass="btn btn-info btn-block red" runat="server" Text="Guardar Cambios" Enabled="False" />
                                                   
                                                                    <asp:Button ID="btnCancelarUsu" CssClass="btn btn-info btn-block blue-grey" runat="server" Text="Cancelar" />
                                                                    <asp:CheckBox ID="CheckBox1" runat="server" Visible="false" />
                                            
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:View>
                <asp:View ID="View2" runat="server">
                    <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
                        <div class="row user-infos cyruxx">
                            <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                                <div class="panel panel-primary">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">Restablecer acceso de usuario en el sistema</h3>
                                    </div>
                                    <div class="panel-body">
                                        <div class="">

                                            <div class="auto-style5">

                                                <img class="" src="/imagenes/remove-user.jpg" width="200" />
                                                &nbsp;
                                            <h1 class="h3 mb-3 font-weight-normal text-uppercase  text-info">RESTABLECER USUARIOS</h1>
                                            </div>
                                            <div class="form-group">
                                                <div>
                                              
                                                            <p>Nombre de Usuario a Restablecer:</p>
                                                     
                                                                <asp:TextBox ID="TXTUSERREST" runat="server" placeholder="Usuario" CssClass="form-control"></asp:TextBox>
                                               
                                           
                                                                <p class="MsoNormal">
                                                                    Al crear la validación del usuario final ya sea administrador o usuario, se puede activar el perfil.
                                                                </p>
                                                  
                                                                <asp:Button ID="BtnRestablecerUser" CssClass="btn btn-info btn-block red" runat="server" Text="RESTABLECER ACCESO DE PERFIL" />
                                                       
                                                                <asp:CheckBox ID="CheckBox2" runat="server" Visible="false" />
                                                
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:View>

            </asp:MultiView>
        </asp:View>
    </asp:MultiView>
</asp:Content>
