<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="GestionActivos.aspx.vb" Inherits="SoporteVersion_2.GestionActivos" %>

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
    <link href="/bower_components/morris.js/morris.css" rel="stylesheet" />
    <link href="/css/estiloevaluacionydescarte.css" rel="stylesheet" />
    <link rel="stylesheet" href="/plugins/bootstrap-slider/slider.css">
    <script type="text/javascript">
        $(document).ready(function () {
            cargarIDdata();
        })
        function cargarPagina() {
            location.reload(true);
        }
        function cargarIDdata() {
            $.ajax({
                url: '/WebService/WebServiceACTIVOS.asmx/GetnumerodeEquipos',
                dataType: "json",
                method: 'GET',
                success: function (data) {
                    var employeeTable = $('#TOTALDEACTIVOS');

                    $(data).each(function (index, emp) {
                        employeeTable.append(emp.numero
                      );
                    });
                    var x = document.getElementById("TOTALDEACTIVOS").innerText;
                    var suma = parseInt(x) + parseInt(1);
                    document.getElementById("PROXIMOREGISTRO").innerText = suma;
                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
    </script>
    <%-- CODIGO DE GUARDADO --%>
    <script type="text/javascript">
        function cargarPagina() {
            location.reload(true);
        }
        function limpiarMODAL() {
            //__doPostBack("ImpresionActivoServer", "");
            document.getElementById("<%= ActivoImpresion.ClientID %>").value = "";

        }
    </script>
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
        $(function () {
            //Date picker
            $('#<%=datepicker2.ClientID%>').datepicker({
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
    <script>
        function GuardarActivo() {
            var datos = {};
            datos.activo = $('#<%=txtactivo.ClientID %>').val();
            datos.descripcion = $('#<%=Descripcion.ClientID %>').val();
            datos.marca = $('#<%=Marca.ClientID %>').val();
            datos.modelo = $('#<%=Modelo.ClientID %>').val();
            datos.serie = $('#<%=Serie.ClientID %>').val();
            datos.estado = $('#<%=estado.ClientID %>').val();
            datos.fecha_instalacion = $('#<%=datepicker.ClientID %>').val();
            datos.fecha_adquisicion = $('#<%=datepicker2.ClientID %>').val();
            datos.provincia = $('#<%=provincia.ClientID %>').val();
            datos.unidadpertenece = $('#<%=TbxUnidadEjec.ClientID %>').val();
            datos.pertenecepartamento = $('#<%=Departamentocbx.ClientID %>').val();
            datos.SistemOperativo = $('#<%=sistemaOperativo.ClientID %>').val();
            datos.observaciones = $('#<%=Observaciones.ClientID %>').val();
            datos.UserID = $('#<%= REGISTROConfir.ClientID %>').text();

            $.ajax({
                url: '/WebService/WebServiceACTIVOS.asmx/InsertarActvios',
                method: 'post',
                data: '{act: ' + JSON.stringify(datos) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    //alert("Correcto");
                    LimpiarDescarte();
                    //cargarIDdata();
                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
    </script>

    <script type="text/javascript">
        function valida() {
            var ok = true;
            var msg = "Debes escribir contenido en los campos:\n";
            if (document.getElementById("<%=txtactivo.ClientID %>").value == "") {
                msg += "- activo\n";
                ok = false;
            }
            if (document.getElementById("<%=Descripcion.ClientID %>").value == "") {
                msg += "- Descripcion\n";
                ok = false;
            }
            if (document.getElementById("<%=Marca.ClientID %>").value == "") {
                msg += "- Marca\n";
                ok = false;
            }
            if (document.getElementById("<%=Serie.ClientID %>").value == "") {
                msg += "- serie \n";
                ok = false;
            }
            if (document.getElementById("<%=Modelo.ClientID %>").value == "") {
                msg += "- Modelo\n";
                ok = false;
            }
         <%--   if (document.getElementById("<%=estado.ClientID %>").value == "") {
                msg += "- Condición \n";
                ok = false;
            }--%>
   <%--         if (document.getElementById("<%=datepicker.ClientID %>").value == "") {
                msg += "- Fecha de Instalación \n";
                ok = false;
            }

            if (document.getElementById("<%=datepicker2.ClientID %>").value == "") {
                msg += "- Fecha de Adquisición \n";
                ok = false;
            }

            if (document.getElementById("<%=sistemaOperativo.ClientID %>").value == "") {
                msg += "- Sistema Operativo \n";
                ok = false;
            }--%>

            if (document.getElementById("<%=provincia.ClientID %>").value == "") {
                msg += "- Provincia \n";
                ok = false;
            }

            if (document.getElementById("<%=TbxUnidadEjec.ClientID %>").value == "") {
                msg += "- Unidad Ejecutora \n";
                ok = false;
            }
            if (document.getElementById("<%=Departamentocbx.ClientID %>").value == "") {
                msg += "- Departamento\n";
                ok = false;
            }
          <%--  if (document.getElementById("<%=Observaciones.ClientID %>").value == "") {
                msg += "- Observaciones \n";
                ok = false;
            }--%>
            if (ok == false)
                alert(msg);


            if (ok == true) {
                //alert("correcto");
                GuardarActivo();
                modalVisor();

            }
        }

    </script>


    <div id="fancy-list-group">
        <div class="row">
            <div class="list-group">
                <a></a>



                <div class="box box-info col-md-3">


                    <div class="box-header with-border">
                        <h3 class="box-title">Inventario y Registro de Activos              
                     
                        </h3>

                        <div class="box-tools pull-right">
                            <button type="button" class="btn btn-box-tool" data-widget="collapse">
                                <i class="fa fa-minus"></i>
                            </button>
                            <button type="button" class="btn btn-box-tool" data-widget="remove"><i class="fa fa-times"></i></button>
                        </div>
                    </div>
                    <div class="box-body chart-responsive">
                        <div class="">
                            <li class="list-group-item list-group-item-info">
                                <div class="list-group-item-addon">
                                    <span class="glyphicon glyphicon-home"></span>
                                </div>
                                <div class="list-group-item-content">
                                    <h4 class="list-group-item-heading">Administrador de Activos</h4>
                                    <p class="list-group-item-text">Formulario Web para el Registro Activos.</p>
                                    <p class="list-group-item-text">Total de Activos: <span id="TOTALDEACTIVOS"></span></p>
                                    <p class="list-group-item-text">Registro: <span id="PROXIMOREGISTRO"></span></p>
                                    <p class="list-group-item-text">
                                        ID de Tramite: 
                                            <asp:Label ID="REGISTROConfir" runat="server" Text="Label"></asp:Label>
                                    </p>
                                </div>
                            </li>
                        </div>
                    </div>
                    <!-- /.box-body -->
                </div>
            </div>
        </div>
    </div>
    <div class="box-header with-border">
        <h3 class="box-title">Controles</h3>
    </div>

    <div class="well text-center">
        <button type="button" class="btn btn-hot text-uppercase btn btn-success" onclick="cargarPagina();">Nuevo Activo</button>
        <button type="button" class="btn btn-sunny text-uppercase btn btn-primary" onclick="valida();">Guardar Activo</button>
        <button id="CancelarT" type="button" class="btn btn-fresh text-uppercase btn btn-info" runat="server">Cancelar </button>
        <button type="button" class="btn btn-sky text-uppercase  btn btn-danger" data-toggle="modal" data-target="#modal-default">Imprimir</button>

    </div>
    <div class="box-header with-border">
        <h3 class="box-title">Formulario de Registro</h3>
    </div>
    <table class="table table-striped">

        <tbody>
            <tr>
                <td>
                    <fieldset>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Activo</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                                    <asp:TextBox ID="txtactivo" placeholder="activo" runat="server" CssClass="form-control"></asp:TextBox>

                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Descripción</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-edit"></i></span>
                            
                                     <asp:DropDownList ID="Descripcion" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="IDDescripcion" TargetControlID="Descripcion" PromptText="Seleccionar Descripción"
                                        PromptValue="" ServicePath="/WebService/WebServiceACTIVOS.asmx" ServiceMethod="Get_Descripcion" runat="server"
                                        Category="Descripcion" LoadingText="cargando..." />

                                      </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Marca</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-edit"></i></span>                                 
                                    <asp:DropDownList ID="Marca" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="idMarca" TargetControlID="Marca" PromptText="Seleccionar Marca"
                                        PromptValue="" ServicePath="/WebService/WebServiceACTIVOS.asmx" ServiceMethod="Get_marca" runat="server"
                                        Category="idMarca" LoadingText="cargando..." />

                                    
                                     </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Modelo</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-edit"></i></span>
                                    <asp:TextBox ID="Modelo" placeholder="Modelo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Serie</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-edit"></i></span>
                                    <asp:TextBox ID="Serie" placeholder="Serie" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Estado</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-comment"></i></span>
                                    <asp:DropDownList ID="estado" class="form-control" runat="server" ToolTip="Seleccionar Estado">
                                        <asp:ListItem></asp:ListItem>
                                        <asp:ListItem>Buen Estado</asp:ListItem>
                                        <asp:ListItem>Descartado</asp:ListItem>
                                        <asp:ListItem>Dañado</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Fecha de Instalación</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-calendar"></i></span>
                                    <asp:TextBox type="text" ID="datepicker" placeholder="Fecha de Instalación" class="form-control" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Fecha de Adquisición</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon" style="max-width: 100%;"><i class="glyphicon glyphicon-calendar"></i></span>
                                    <asp:TextBox type="text" ID="datepicker2" placeholder="Fecha de Adquisición" class="form-control" runat="server"></asp:TextBox>

                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Sistema Operativo</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-tasks"></i></span>
                                    <asp:TextBox ID="sistemaOperativo" placeholder="Sistema Operativo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                    </fieldset>

                </td>
                <td>
                    <fieldset>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Provincia</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-menu-hamburger"></i></span>
                                    <asp:DropDownList ID="provincia" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlCountries" TargetControlID="provincia" PromptText="Seleccionar Provincia"
                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetProvincia" runat="server"
                                        Category="ProvinciaId" LoadingText="cargando..." />

                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Unidad Ejecutora</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-menu-hamburger"></i></span>

                                    <asp:DropDownList ID="TbxUnidadEjec" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlStates" TargetControlID="TbxUnidadEjec" PromptText="Seleccionar Unidad Ejecutora"
                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                        Category="ueId" ParentControlID="provincia" LoadingText="cargando..." />

                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Departamento o Sección</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-menu-hamburger"></i></span>
                                    <asp:DropDownList ID="Departamentocbx" CssClass="form-control" runat="server">
                                    </asp:DropDownList>
                                    <cc1:CascadingDropDown ID="cdlCities" TargetControlID="Departamentocbx" PromptText="Seleccionar Departamento"
                                        PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="Getdepartamento" runat="server"
                                        Category="departamentoId" ParentControlID="TbxUnidadEjec" LoadingText="cargando..." />


                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-md-4 control-label">Observaciones</label>
                            <div class="col-md-8 inputGroupContainer">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-text-size"></i></span>
                                    <asp:TextBox runat="server" ID="Observaciones" CssClass="form-control" TextMode="MultiLine" Rows="7" Wrap="False" />
                                </div>
                            </div>
                        </div>

                    </fieldset>
                </td>
            </tr>
        </tbody>
    </table>
    <div class="box box-info">
        <div class="box-header with-border">
            <h3 class="box-title">Inventario de Registro de Activo  
                <asp:DropDownList ID="Fechas" onchange="regsitrar()" CssClass="form-control" runat="server">
                </asp:DropDownList>
                <cc1:CascadingDropDown ID="CascadingDropDown1" TargetControlID="Fechas" PromptText="Seleccionar Año"
                    PromptValue="" ServicePath="/WebService/WebServiceACTIVOS.asmx" ServiceMethod="GetAÑOS" runat="server"
                    Category="ProvinciaId" LoadingText="cargando..." />

            </h3>

            <div class="box-tools pull-right">
                <button type="button" class="btn btn-box-tool" data-widget="collapse">
                    <i class="fa fa-minus"></i>
                </button>
                <button type="button" class="btn btn-box-tool" data-widget="remove"><i class="fa fa-times"></i></button>
            </div>
        </div>
        <div class="box-body chart-responsive">

            <div class="chart" id="line-chart" style="height: 300px;"></div>
        </div>
        <!-- /.box-body -->
    </div>

    <!-- Morris.js charts -->
    <script src="/bower_components/raphael/raphael.min.js"></script>
    <script src="/bower_components/morris.js/morris.min.js"></script>
    <!-- FastClick -->
    <script src="/bower_components/fastclick/lib/fastclick.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "/WebService/WebServiceGRAFICAS_Activos.aspx/GetPiechartData",
                data: "",
                data: "{'año':'" + "1997" + "'}",
                contentType: 'application/json; utf-8',
                dataType: 'json',
                async: "true",
                cache: "false",
                success: function (result) {
                    $("#line-chart").empty();
                    OnSuccess(result.d);
                },
                error: function (xhr, status, error) {
                    alert("Seleccionar Año Para Graficar Datos");
                }
            });
            function OnSuccess(response) {
                var line = new Morris.Line({
                    element: 'line-chart',
                    resize: true,
                    data: $.parseJSON(response),
                    xkey: 'month',
                    ykeys: ['Activos'],
                    labels: ['Activos Registrados:'],
                    lineColors: ['#3c8dbc'],
                    hideHover: 'auto',
                    xLabelAngle: 70,
                    xLabelFormat: function (x) {
                        var IndexToMonth = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"];
                        var month = IndexToMonth[x.getMonth()];
                        var year = x.getFullYear();
                        return year + ' ' + month;
                    },
                    dateFormat: function (x) {
                        var IndexToMonth = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"];
                        var month = IndexToMonth[new Date(x).getMonth()];
                        var year = new Date(x).getFullYear();
                        return year + ' ' + month;
                    },
                    resize: true
                });
            }
        });
        function regsitrar() {
            $.ajax({
                type: "POST",
                url: "/WebService/WebServiceGRAFICAS_Activos.aspx/GetPiechartData",
                data: "",
                data: "{'año':'" + $('#<%=Fechas.ClientID%>').val() + "'}",
                contentType: 'application/json; utf-8',
                dataType: 'json',
                async: "true",
                cache: "false",
                success: function (result) {
                    $("#line-chart").empty();
                    OnSuccess(result.d);
                },
                error: function (xhr, status, error) {
                    alert("Seleccionar Año Para Graficar Datos");
                }
            });
            function OnSuccess(response) {
                var line = new Morris.Line({
                    element: 'line-chart',
                    resize: true,
                    data: $.parseJSON(response),
                    xkey: 'month',
                    ykeys: ['Activos'],
                    labels: ['Activos Registrados:'],
                    lineColors: ['#3c8dbc'],
                    hideHover: 'auto',
                    xLabelAngle: 70,
                    xLabelFormat: function (x) {
                        var IndexToMonth = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"];
                        var month = IndexToMonth[x.getMonth()];
                        var year = x.getFullYear();
                        return year + ' ' + month;
                    },
                    dateFormat: function (x) {
                        var IndexToMonth = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"];
                        var month = IndexToMonth[new Date(x).getMonth()];
                        var year = new Date(x).getFullYear();
                        return year + ' ' + month;
                    },
                    resize: true
                });
            }
        };
    </script>

    <!-- Modal -->
    <div class="modal fade" id="myModal" role="dialog">
        <div class="modal-dialog">

            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header" style="padding: 35px 50px; background-color: #f39c12;">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <at><span class="txttam  fa fa-cog"></span> ¡Advertencia!</at>
                </div>
                <div class="modal-body" style="padding: 40px 50px;">

                    <div class="form-group">
                        <label for="usrname">¿Desea cancelar el tramite o continuar?.</label>
                    </div>

                    <hr />
                    <button type="submit" class="btn btn-success btn-block" data-dismiss="modal">Continuar</button>
                    <%--                        <asp:Button CssClass="btn btn-danger btn-block" ID="CancelTramite" OnClientClick="cargarPagina();" runat="server" Text="Cancelar Tramite" />--%>
                    <button type="submit" class="btn btn-danger btn-block" onclick="cargarPagina();" data-dismiss="modal">Cancelar Tramite</button>

                </div>
                <%--                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger btn-default pull-left" data-dismiss="modal"><span class="glyphicon glyphicon-remove"></span>Salir</button>

                    </div>--%>
            </div>

        </div>
    </div>
    <script>
        $(document).ready(function () {
            $("#<%=CancelarT.ClientID %>").click(function () {
                $("#myModal").modal();
            });
        });
    </script>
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
                    <asp:Button ID="Imprimir" OnClick="Imprimir_Click" class="btn btn-primary" runat="server" Text="Imprimir" />

                </div>
            </div>
            <!-- /.modal-content -->
        </div>
        <!-- /.modal-dialog -->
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

    <!-- Modal -->
    <div class="modal fade" id="ModalImpresion" role="dialog">
        <div class="modal-dialog">

            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header" style="padding: 35px 50px;">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <ap><span class="txttam  fa fa-check"></span> ¡Correcto!</ap>
                </div>
                <div class="modal-body" style="padding: 40px 50px;">

                    <div class="form-group">
                        <label for="usrname">Haga clic en el botón de abajo para Regar al Sito.</label>
                    </div>
                    <hr />
                    <button type="submit" class="btn btn-success btn-block" onclick="cargarPagina();" data-dismiss="modal">Aceptar</button>
                </div>
                <%--                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger btn-default pull-left" data-dismiss="modal"><span class="glyphicon glyphicon-remove"></span>Salir</button>

                    </div>--%>
            </div>

        </div>
    </div>
    <script>
        function modalVisor() {
            $("#ModalImpresion").modal();
        }
    </script>
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
</asp:Content>
