<%@ Page Language="vb" EnableEventValidation="false" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ModificarEvaluacion.aspx.vb" Inherits="SoporteVersion_2.WebForm5" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
    <link href="/css/estiloevaluacionydescarte.css" rel="stylesheet" />

    <%-- consultar datos --%>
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
    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%=BuscarRegistro.ClientID %>').click(function () {
                var numactivo = $('#<%=RegistroDatosConsulta.ClientID %>').val();
                $.ajax({
                    url: '/WebService/WebServiceEVALUACION.asmx/GetDatosEvaluacion',
                    data: { numero: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);

                        $('#<%=provincia.ClientID %>').html(jQueryXml.find('provincia'));
                        $('#<%=TbxUnidadEjec.ClientID %>').html(jQueryXml.find('unidadejec'));
                        $('#<%=Departamentocbx.ClientID %>').html(jQueryXml.find('departamento'));
                        $('#<%=jefedeparTextBox1.ClientID %>').val(jQueryXml.find('jefedepartamento').text());

                        $('#<%=jefedeldepartamentotecnico.ClientID %>').val(jQueryXml.find('jefedesoporte').text());
                        $('#<%=tecnicoEvaluador.ClientID %>').val(jQueryXml.find('tecnicoeva').text());

                        $('#<%=datepicker.ClientID %>').val(jQueryXml.find('fecha').text());

                        $('#<%=activo1.ClientID %>').val(jQueryXml.find('activo1').text());
                        $('#<%=activo2.ClientID %>').val(jQueryXml.find('activo2').text());
                        $('#<%=activo3.ClientID %>').val(jQueryXml.find('activo3').text());
                        $('#<%=activo4.ClientID %>').val(jQueryXml.find('activo4').text());
                        $('#<%=activo5.ClientID %>').val(jQueryXml.find('activo5').text());

                        $('#<%=Descripcion1.ClientID %>').val(jQueryXml.find('Descripcion1').text());
                        $('#<%=Descripcion2.ClientID %>').val(jQueryXml.find('Descripcion2').text());
                        $('#<%=Descripcion3.ClientID %>').val(jQueryXml.find('Descripcion3').text());
                        $('#<%=Descripcion4.ClientID %>').val(jQueryXml.find('Descripcion4').text());
                        $('#<%=Descripcion5.ClientID %>').val(jQueryXml.find('Descripcion5').text());

                        $('#<%=Marca1.ClientID %>').val(jQueryXml.find('marca1').text());
                        $('#<%=Marca2.ClientID %>').val(jQueryXml.find('marca2').text());
                        $('#<%=Marca3.ClientID %>').val(jQueryXml.find('marca3').text());
                        $('#<%=Marca4.ClientID %>').val(jQueryXml.find('marca4').text());
                        $('#<%=Marca5.ClientID %>').val(jQueryXml.find('marca5').text());

                        $('#<%=serie1.ClientID %>').val(jQueryXml.find('serie1').text());
                        $('#<%=serie2.ClientID %>').val(jQueryXml.find('serie2').text());
                        $('#<%=serie3.ClientID %>').val(jQueryXml.find('serie3').text());
                        $('#<%=serie4.ClientID %>').val(jQueryXml.find('serie4').text());
                        $('#<%=serie5.ClientID %>').val(jQueryXml.find('serie5').text());

                        $('#<%=Modelo1.ClientID %>').val(jQueryXml.find('modelo1').text());
                        $('#<%=Modelo2.ClientID %>').val(jQueryXml.find('modelo2').text());
                        $('#<%=Modelo3.ClientID %>').val(jQueryXml.find('modelo3').text());
                        $('#<%=Modelo4.ClientID %>').val(jQueryXml.find('modelo4').text());
                        $('#<%=Modelo5.ClientID %>').val(jQueryXml.find('modelo5').text());

                        $('#<%=DropDownList1.ClientID %>').val(jQueryXml.find('condicion1').text());
                        $('#<%=DropDownList2.ClientID %>').val(jQueryXml.find('condicion2').text());
                        $('#<%=DropDownList3.ClientID %>').val(jQueryXml.find('condicion3').text());
                        $('#<%=DropDownList4.ClientID %>').val(jQueryXml.find('condicion4').text());
                        $('#<%=DropDownList5.ClientID %>').val(jQueryXml.find('condicion5').text());

                        $('#<%= Detalle.ClientID %>').val(jQueryXml.find('detalle').text());

                    },
                    error: function (err) {
                        alert("No existe el REGISTRO Consultado");
                        LimpiarDescarte();
                    }
                });

            });
        });
    </script>
    <script type="text/javascript">
        function FUNBuscarText(e) {
            if (e.keyCode == 13) {
                document.getElementById("<%=BuscarRegistro.ClientID%>").click();
            }
        }
    </script>

    <%-- CODIGO DE editar --%>
    <script>
        function EditarDescarte() {
            var datos = {};
            datos.numero = $('#<%=RegistroDatosConsulta.ClientID %>').val();
            datos.jefedepartamento = $('#<%=jefedeparTextBox1.ClientID %>').val();
            datos.tecnicoeva = $('#<%=tecnicoEvaluador.ClientID %>').val();
            datos.jefedesoporte = $('#<%=jefedeldepartamentotecnico.ClientID %>').val();
            datos.jefeunidadejecut = $('#<%=jefedeldepartamentotecnico.ClientID %>').val();

            datos.fecha = $('#<%=datepicker.ClientID %>').val();

            datos.activo1 = $('#<%=activo1.ClientID %>').val();
            datos.activo2 = $('#<%=activo2.ClientID %>').val();
            datos.activo3 = $('#<%=activo3.ClientID %>').val();
            datos.activo4 = $('#<%=activo4.ClientID %>').val();
            datos.activo5 = $('#<%=activo5.ClientID %>').val();

            datos.Descripcion1 = $('#<%=Descripcion1.ClientID %>').val();
            datos.Descripcion2 = $('#<%=Descripcion2.ClientID %>').val();
            datos.Descripcion3 = $('#<%=Descripcion3.ClientID %>').val();
            datos.Descripcion4 = $('#<%=Descripcion4.ClientID %>').val();
            datos.Descripcion5 = $('#<%=Descripcion5.ClientID %>').val();

            datos.marca1 = $('#<%=Marca1.ClientID %>').val();
            datos.marca2 = $('#<%=Marca2.ClientID %>').val();
            datos.marca3 = $('#<%=Marca3.ClientID %>').val();
            datos.marca4 = $('#<%=Marca4.ClientID %>').val();
            datos.marca5 = $('#<%=Marca5.ClientID %>').val();

            datos.serie1 = $('#<%=serie1.ClientID %>').val();
            datos.serie2 = $('#<%=serie2.ClientID %>').val();
            datos.serie3 = $('#<%=serie3.ClientID %>').val();
            datos.serie4 = $('#<%=serie4.ClientID %>').val();
            datos.serie5 = $('#<%=serie5.ClientID %>').val();

            datos.modelo1 = $('#<%=Modelo1.ClientID %>').val();
            datos.modelo2 = $('#<%=Modelo2.ClientID %>').val();
            datos.modelo3 = $('#<%=Modelo3.ClientID %>').val();
            datos.modelo4 = $('#<%=Modelo4.ClientID %>').val();
            datos.modelo5 = $('#<%=Modelo5.ClientID %>').val();

            datos.condicion1 = $('#<%=DropDownList1.ClientID %>').val();
            datos.condicion2 = $('#<%=DropDownList2.ClientID %>').val();
            datos.condicion3 = $('#<%=DropDownList3.ClientID %>').val();
            datos.condicion4 = $('#<%=DropDownList4.ClientID %>').val();
            datos.condicion5 = $('#<%=DropDownList5.ClientID %>').val();

            datos.detalle = $('#<%=Detalle.ClientID %>').val();
    <%--        datos.UserID = $('#<%= REGISTROConfir.ClientID %>').text();--%>
            $.ajax({
                url: '/WebService/WebServiceEVALUACION.asmx/EditarEvaluacion',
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
            if (document.getElementById("<%=activo1.ClientID %>").value == "") {
                msg += "- activo 1\n";
                ok = false;
            }
            if (document.getElementById("<%=Descripcion1.ClientID %>").value == "") {
                msg += "- Descripcion 1\n";
                ok = false;
            }
            if (document.getElementById("<%=Marca1.ClientID %>").value == "") {
                msg += "- Marca 1\n";
                ok = false;
            }
            if (document.getElementById("<%=serie1.ClientID %>").value == "") {
                msg += "- serie 1\n";
                ok = false;
            }
            if (document.getElementById("<%=Modelo1.ClientID %>").value == "") {
                msg += "- Modelo 1\n";
                ok = false;
            }
            if (document.getElementById("<%=DropDownList1.ClientID %>").value == "") {
                msg += "- Condición \n";
                ok = false;
            }
<%--            if (document.getElementById("<%=provincia.ClientID %>").value == "") {
                msg += "- provincia \n";
                ok = false;
            }

            if (document.getElementById("<%=TbxUnidadEjec.ClientID %>").value == "") {
                msg += "- Unidad Ejecutora \n";
                ok = false;
            }

            if (document.getElementById("<%=Departamentocbx.ClientID %>").value == "") {
                msg += "- Departamento \n";
                ok = false;
            }--%>

   <%--         if (document.getElementById("<%=datepicker.ClientID %>").value == "") {
                msg += "- Fecha \n";
                ok = false;
            }--%>

            if (document.getElementById("<%=jefedeparTextBox1.ClientID %>").value == "") {
                msg += "- Jefe De Departamento \n";
                ok = false;
            }
            if (document.getElementById("<%=tecnicoEvaluador.ClientID %>").value == "") {
                msg += "- Tecnico Evaluador \n";
                ok = false;
            }
            if (document.getElementById("<%=Detalle.ClientID %>").value == "") {
                msg += "- Detalle \n";
                ok = false;
            }
            if (document.getElementById("<%=jefedeldepartamentotecnico.ClientID %>").value == "") {
                msg += "- Jefe del Departamento \n";
                ok = false;
            }

            if (ok == false)
                alert(msg);


            if (ok == true) {
                //alert("correcto");
                EditarDescarte();
                modalVisor();
            }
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
    </script>
    <%-- CODIGO DE GUARDADO --%>
    <script type="text/javascript">
        function cargarPagina() {
            location.reload(true);
        }
        function cargarIDdata() {
            $.ajax({
                url: '/WebService/WebServiceEVALUACION.asmx/Getnumeroevaluacion',
                dataType: "json",
                method: 'GET',
                success: function (data) {
                    var employeeTable = $('#TOTALDEDESCARTE');

                    $(data).each(function (index, emp) {
                        employeeTable.append(emp.numero
                        );
                    });
                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
        $(document).ready(function () {
            cargarIDdata();
        })
        function RefrescarIDtramitre() {
            $.ajax({
                url: '/WebService/WebServiceEVALUACION.asmx/Getnumeroevaluacion',
                dataType: "json",
                method: 'GET',
                success: function (data) {
                    var employeeTable = $('#TOTALDEDESCARTE');

                    $(data).each(function (index, emp) {
                        employeeTable.append(emp.numero
                        );
                    });
                    var x = document.getElementById("TOTALDEDESCARTE").innerText;
                    var suma = parseInt(x) + parseInt(1);
                    document.getElementById("REGISTROConfir").innerText = suma;
                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
    </script>
    <script>
        function LimpiarDescarte() {
            limpiar1();
            limpiar2();
            limpiar3();
            limpiar4();
            limpiar5();
            document.getElementById("TOTALDEDESCARTE").innerText = "";
            document.getElementById("PROXIMOREGISTRO").innerText = "";
            document.getElementById("<%=provincia.ClientID %>").textContent = "";
            document.getElementById("<%=TbxUnidadEjec.ClientID %>").value = "";
            document.getElementById("<%=Departamentocbx.ClientID %>").value = "";
            document.getElementById("<%=datepicker.ClientID %>").value = "";
            document.getElementById("<%=TbxUnidadEjec.ClientID %>").value = "";
            document.getElementById("<%=Modelo1.ClientID %>").value = "";
            document.getElementById("<%=jefedeparTextBox1.ClientID %>").value = "";
            document.getElementById("<%=tecnicoEvaluador.ClientID %>").value = "";
            document.getElementById("<%=Detalle.ClientID %>").value = "";
            document.getElementById("<%=jefedeldepartamentotecnico.ClientID %>").value = "";
<%--            document.getElementById("<%= jefedireccionTextBox1.ClientID %>").value = "";--%>
            datos.UserID = $('#<%= REGISTROConfir.ClientID %>').text();
        }
    </script>
    <%-- FIN DE CODIGO DE GUARDADO --%>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%=BuscarA1.ClientID %>').click(function () {
                var numactivo = $('#<%=activo1.ClientID %>').val();
                $.ajax({
                    url: '/WebService/WebServiceDESCARTE.asmx/GetDatosActivos',
                    data: { activo: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);
                        $('#<%=Descripcion1.ClientID %>').val(jQueryXml.find('descripcion').text());
                        $('#<%=Marca1.ClientID %>').val(jQueryXml.find('marca').text());
                        $('#<%=serie1.ClientID %>').val(jQueryXml.find('serie').text());
                        $('#<%=Modelo1.ClientID %>').val(jQueryXml.find('modelo').text());
                    },
                    error: function (err) {
                        alert("No existe el activo Consultado");
                    }
                });
            });

            $('#<%=BuscarA2.ClientID %>').click(function () {

                var numactivo = $('#<%=activo2.ClientID %>').val();

                $.ajax({
                    url: '/WebService/WebServiceDESCARTE.asmx/GetDatosActivos',
                    data: { activo: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);
                        $('#<%=Descripcion2.ClientID %>').val(jQueryXml.find('descripcion').text());
                        $('#<%=Marca2.ClientID %>').val(jQueryXml.find('marca').text());
                        $('#<%=serie2.ClientID %>').val(jQueryXml.find('serie').text());
                        $('#<%=Modelo2.ClientID %>').val(jQueryXml.find('modelo').text());

                    },
                    error: function (err) {
                        alert("No existe el activo Consultado");
                    }
                });
            });

            $('#<%=BuscarA3.ClientID %>').click(function () {

                var numactivo = $('#<%=activo3.ClientID %>').val();

                $.ajax({
                    url: '/WebService/WebServiceDESCARTE.asmx/GetDatosActivos',
                    data: { activo: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);
                        $('#<%=Descripcion3.ClientID %>').val(jQueryXml.find('descripcion').text());
                        $('#<%=Marca3.ClientID %>').val(jQueryXml.find('marca').text());
                        $('#<%=serie3.ClientID %>').val(jQueryXml.find('serie').text());
                        $('#<%=Modelo3.ClientID %>').val(jQueryXml.find('modelo').text());

                    },
                    error: function (err) {
                        alert("No existe el activo Consultado");
                    }
                });
            });

            $('#<%=BuscarA4.ClientID %>').click(function () {

                var numactivo = $('#<%=activo4.ClientID %>').val();

                $.ajax({
                    url: '/WebService/WebServiceDESCARTE.asmx/GetDatosActivos',
                    data: { activo: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);
                        $('#<%=Descripcion4.ClientID %>').val(jQueryXml.find('descripcion').text());
                        $('#<%=Marca4.ClientID %>').val(jQueryXml.find('marca').text());
                        $('#<%=serie4.ClientID %>').val(jQueryXml.find('serie').text());
                        $('#<%=Modelo4.ClientID %>').val(jQueryXml.find('modelo').text());

                    },
                    error: function (err) {
                        alert("No existe el activo Consultado");
                    }
                });
            });

            $('#<%=BuscarA5.ClientID %>').click(function () {

                var numactivo = $('#<%=activo5.ClientID %>').val();

                $.ajax({
                    url: '/WebService/WebServiceDESCARTE.asmx/GetDatosActivos',
                    data: { activo: numactivo },
                    method: 'post',
                    dataType: 'xml',
                    success: function (data) {
                        var jQueryXml = $(data);
                        $('#<%=Descripcion5.ClientID %>').val(jQueryXml.find('descripcion').text());
                        $('#<%=Marca5.ClientID %>').val(jQueryXml.find('marca').text());
                        $('#<%=serie5.ClientID %>').val(jQueryXml.find('serie').text());
                        $('#<%=Modelo5.ClientID %>').val(jQueryXml.find('modelo').text());

                    },
                    error: function (err) {
                        alert("No existe el activo Consultado");
                    }
                });
            });
        });
    </script>
    <script type="text/javascript">

        //evento OnLoad

        <%--        function Eninicio() {
            var tab2 = document.getElementById("<%=tbbody2.ClientID %>")
            var tab3 = document.getElementById("<%=tbbody3.ClientID %>")
            var tab4 = document.getElementById("<%=tbbody4.ClientID %>")
            var tab5 = document.getElementById("<%=tbbody5.ClientID %>")

            tab2.classList.add("hidden");
            tab3.classList.add("hidden");
            tab4.classList.add("hidden");
            tab5.classList.add("hidden");
        }--%>
        function limpiar1() {
            document.getElementById("<%=activo1.ClientID %>").value = "";
            document.getElementById("<%=Descripcion1.ClientID %>").value = "";
            document.getElementById("<%=Marca1.ClientID %>").value = "";
            document.getElementById("<%=serie1.ClientID %>").value = "";
            document.getElementById("<%=Modelo1.ClientID %>").value = "";
        }
        function limpiar2() {
            document.getElementById("<%=activo2.ClientID %>").value = "";
            document.getElementById("<%=Descripcion2.ClientID %>").value = "";
            document.getElementById("<%=Marca2.ClientID %>").value = "";
            document.getElementById("<%=serie2.ClientID %>").value = "";
            document.getElementById("<%=Modelo2.ClientID %>").value = "";
        }
        function limpiar3() {
            document.getElementById("<%=activo3.ClientID %>").value = "";
            document.getElementById("<%=Descripcion3.ClientID %>").value = "";
            document.getElementById("<%=Marca3.ClientID %>").value = "";
            document.getElementById("<%=serie3.ClientID %>").value = "";
            document.getElementById("<%=Modelo3.ClientID %>").value = "";
        }
        function limpiar4() {
            document.getElementById("<%=activo4.ClientID %>").value = "";
            document.getElementById("<%=Descripcion4.ClientID %>").value = "";
            document.getElementById("<%=Marca4.ClientID %>").value = "";
            document.getElementById("<%=serie4.ClientID %>").value = "";
            document.getElementById("<%=Modelo4.ClientID %>").value = "";
        }
        function limpiar5() {
            document.getElementById("<%=activo5.ClientID %>").value = "";
            document.getElementById("<%=Descripcion5.ClientID %>").value = "";
            document.getElementById("<%=Marca5.ClientID %>").value = "";
            document.getElementById("<%=serie5.ClientID %>").value = "";
            document.getElementById("<%=Modelo5.ClientID %>").value = "";
        }
    </script>
    <script type="text/javascript">

        //tabla 1

        function Habilitartab2() {
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")
<%--            var Ocultar = document.getElementById("<%=delltb1.ClientID %>")--%>
            divelement.classList.remove("hidden");
            //Ocultar.disabled = true;
        }
        function Desabilitartab2() {
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")
            divelement.classList.add("hidden");
        }

        //tabla 2

        function Habilitartab3() {
            var divelement = document.getElementById("<%=tbbody3.ClientID %>")
            var Ocultar = document.getElementById("<%=delltb2.ClientID %>")
            divelement.classList.remove("hidden");
            Ocultar.disabled = true;
        }
        function Desabilitartab3() {
<%--            var Ocultar = document.getElementById("<%=delltb1.ClientID %>")--%>
            //Ocultar.removeAttribute('disabled');
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")
            divelement.classList.add("hidden");
        }

        // tabla 3

        function Habilitartab4() {
            var divelement = document.getElementById("<%=tbbody4.ClientID %>")
            var Ocultar = document.getElementById("<%=delltb3.ClientID %>")
            divelement.classList.remove("hidden");
            Ocultar.disabled = true;
        }
        function Desabilitartab4() {
            var Ocultar = document.getElementById("<%=delltb2.ClientID %>")
            Ocultar.removeAttribute('disabled');
            var divelement = document.getElementById("<%=tbbody3.ClientID %>")
            divelement.classList.add("hidden");
        }

        //tabla 4

        function Habilitartab5() {
            var divelement = document.getElementById("<%=tbbody5.ClientID %>")
            var Ocultar = document.getElementById("<%=delltb4.ClientID %>")
            divelement.classList.remove("hidden");
            Ocultar.disabled = true;
        }
        function Desabilitartab5() {
            var Ocultar = document.getElementById("<%=delltb3.ClientID %>")
            Ocultar.removeAttribute('disabled');
            var divelement = document.getElementById("<%=tbbody4.ClientID %>")
            divelement.classList.add("hidden");
        }

        //tabla 5

        function Habilitartab6() {
            var divelement = document.getElementById("<%=tbbody5.ClientID %>")
            var Ocultar = document.getElementById("<%=delltb5.ClientID %>")
            divelement.classList.remove("hidden");
            //Ocultar.disabled = true;
        }
        function Desabilitartab6() {
            var Ocultar = document.getElementById("<%=delltb4.ClientID %>")
            Ocultar.removeAttribute('disabled');
            var divelement = document.getElementById("<%=tbbody5.ClientID %>")
            divelement.classList.add("hidden");
        }

        function MostrarTOdo() {
            var Ocultar = document.getElementById("<%=TODO.ClientID %>")
            Ocultar.classList.remove("hidden");

            var x = document.getElementById("TOTALDEDESCARTE").innerText;
            var suma = parseInt(x) + parseInt(1);
            document.getElementById("PROXIMOREGISTRO").innerText = suma;

        }


    </script>
    <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </cc1:ToolkitScriptManager>
    <div class="user-infos cyruxx">
        <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
            <div class="panel panel-primary">
                <div class="panel-heading">
                    <h3 class="panel-title">Evaluación</h3>
                </div>
                <div id="fancy-list-group">
                    <div class="row">
                        <div class="list-group">
                            <a></a>
                            <div class="col-md-12">
                                <li class="list-group-item list-group-item-info">
                                    <div class="list-group-item-addon">
                                        <span class="glyphicon glyphicon-home"></span>
                                    </div>
                                    <div class="list-group-item-content">
                                        <h4 class="list-group-item-heading">Evaluación Técnica</h4>
                                        <p class="list-group-item-text">Formulario de Evaluación.</p>
                                        <p class="list-group-item-text">Total de Evaluaciones: <span id="TOTALDEDESCARTE"></span></p>
                                        <p class="list-group-item-text">Registro: <span id="PROXIMOREGISTRO"></span></p>
                                        <p class="list-group-item-text">
                                            ID de Tramite: 
                                            <asp:Label ID="REGISTROConfir" runat="server" Text="Label"></asp:Label>
                                        </p>
                                    </div>
                                    <div class="list-group-item-controls">
                                        <span class="label">Controles</span>
                                        <div class="btn-group">
                                            <a data-toggle="tooltip" data-placement="top" title="" data-original-title="Crear nuevo Descarte">
                                                <button runat="server" id="mostrarTODO" onclick="MostrarTOdo();" class="btn btn-default" type="button"><span class="glyphicon glyphicon-plus"></span></button>
                                            </a>
                                        </div>
                                    </div>
                                </li>
                            </div>
                        </div>
                    </div>
                </div>
                <div runat="server" id="TODO">


                    <div class="row">
                        <h2 class="text-center">Consulta de Registros</h2>
                        <hr />
                        <div class="col-xs-12">
                            <div class="well text-center">
                                <div class="input-group">
                                    <input runat="server" id="RegistroDatosConsulta" onkeypress="return FUNBuscarText(event)" type="text" class="form-control" placeholder="Buscar" name="srch-term">

                                    <span class="input-group-btn">
                                        <button runat="server" id="BuscarRegistro" class="btn btn-default" type="button"><i class="glyphicon glyphicon-search"></i></button>
                                    </span>
                                </div>
                                <p></p>
                            </div>
                        </div>
                    </div>








                    <%--
                        <h3>Consulta de Registros </h3>
                        <div class="input-group">
                            <input runat="server" id="RegistroDatosConsulta" onkeypress="return FUNBuscarText(event)" type="text" class="form-control" placeholder="Buscar" name="srch-term">
                            <div class="input-group-btn">
                                <button runat="server" id="BuscarRegistro" class="btn btn-default" type="button"><i class="glyphicon glyphicon-search"></i></button>
                            </div>
                        </div>--%>
                    <table class="table table-bordered table-striped">
                        <thead>
                            <tr>
                                <th class="modal-xl-">Búsqueda</th>
                                <th>Descripciones</th>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <label for="ex2">Agregar Fila</label>
                                </td>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <label for="ex2">Eliminar Fila</label>
                                </td>

                            </tr>
                        </thead>
                        <tbody runat="server" id="tbbody1" class="container-items tableForm ">
                            <tr class="controls">
                                <td class="modal-xl-2">
                                    <div class="form-group required">
                                        <label for="ex2">Activo</label>
                                        <div class="input-group col-xl-3">
                                            <asp:TextBox ID="activo1" class="form-control" placeholder="Buscar Activo..." runat="server"></asp:TextBox>
                                            <span class="input-group-btn">
                                                <button runat="server" id="BuscarA1" class="btn btn-default" type="button"><span class="fa fa-search"></span></button>
                                                <button class="btn btn-default" onclick="limpiar1();" type="button"><span class="fa fa-remove"></span></button>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="form-group required">
                                        <div class="">
                                            <label for="ex2">Descripción</label>
                                            <asp:TextBox ID="Descripcion1" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Marca</label>
                                            <asp:TextBox ID="Marca1" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Serie</label>
                                            <asp:TextBox ID="serie1" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Modelo</label>
                                            <asp:TextBox ID="Modelo1" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Condición</label>

                                            <asp:DropDownList ID="DropDownList1" class="form-control" runat="server" SkinID="Seleccionar Estado" ToolTip="Seleccionar Estado">
                                                <asp:ListItem></asp:ListItem>
                                                <asp:ListItem>Buen Estado</asp:ListItem>
                                                <asp:ListItem>Obsoleto</asp:ListItem>
                                                <asp:ListItem>Dañado</asp:ListItem>
                                                <asp:ListItem>Descartado</asp:ListItem>
                                            </asp:DropDownList>

                                        </div>

                                    </div>
                                </td>
                                <th class="text-center" style="width: 90px;">
                                    <button runat="server" id="addtb1" onclick="Habilitartab2();" type="button" class="btn btn-success btn-xs"><span class="glyphicon glyphicon-plus"></span></button>
                                </th>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <%--                                <button runat="server" id="delltb1" type="button" onclick="Desabilitartab2();" class="btn btn-danger btn-xs"><span class="glyphicon glyphicon-minus"></span></button>--%>
                                </td>
                            </tr>
                        </tbody>
                        <tbody runat="server" id="tbbody2" class="container-items tableForm">
                            <tr class="controls">
                                <td class="modal-xl-2">
                                    <div class="form-group required">
                                        <label for="ex2">Activo</label>
                                        <div class="input-group col-xl-3">
                                            <asp:TextBox ID="activo2" class="form-control" placeholder="Buscar Activo..." runat="server"></asp:TextBox>
                                            <span class="input-group-btn">
                                                <button runat="server" id="BuscarA2" class="btn btn-default" type="button"><span class="fa fa-search"></span></button>

                                                <button class="btn btn-default" onclick="limpiar2();" type="button"><span class="fa fa-remove"></span></button>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="form-group required">
                                        <div class="col-xl-3">
                                            <label for="ex2">Descripción</label>
                                            <asp:TextBox ID="Descripcion2" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Marca</label>
                                            <asp:TextBox ID="Marca2" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Serie</label>
                                            <asp:TextBox ID="serie2" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Modelo</label>
                                            <asp:TextBox ID="Modelo2" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Condición</label>
                                            <asp:DropDownList ID="DropDownList2" class="form-control" runat="server" SkinID="Seleccionar Estado" ToolTip="Seleccionar Estado">
                                                <asp:ListItem></asp:ListItem>
                                                <asp:ListItem>Buen Estado</asp:ListItem>
                                                <asp:ListItem>Obsoleto</asp:ListItem>
                                                <asp:ListItem>Dañado</asp:ListItem>
                                                <asp:ListItem>Descartado</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </td>
                                <th class="text-center" style="width: 90px;">
                                    <button runat="server" id="addtb2" onclick="Habilitartab3();" type="button" class="btn btn-success btn-xs"><span class="glyphicon glyphicon-plus"></span></button>
                                </th>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <button runat="server" id="delltb2" type="button" onclick="Desabilitartab3();" class="btn btn-danger btn-xs"><span class="glyphicon glyphicon-minus"></span></button>
                                </td>
                            </tr>
                        </tbody>
                        <tbody runat="server" id="tbbody3" class="container-items tableForm">
                            <tr class="controls">
                                <td class="modal-xl-2">
                                    <div class="form-group required">
                                        <label for="ex2">Activo</label>
                                        <div class="input-group col-xl-3">
                                            <asp:TextBox ID="activo3" class="form-control" placeholder="Buscar Activo..." runat="server"></asp:TextBox>
                                            <span class="input-group-btn">
                                                <button runat="server" id="BuscarA3" class="btn btn-default" type="button"><span class="fa fa-search"></span></button>

                                                <button class="btn btn-default" onclick="limpiar3();" type="button"><span class="fa fa-remove"></span></button>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="form-group required">
                                        <div class="col-xl-3">
                                            <label for="ex2">Descripción</label>
                                            <asp:TextBox ID="Descripcion3" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Marca</label>
                                            <asp:TextBox ID="Marca3" class="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Serie</label>
                                            <asp:TextBox ID="serie3" class="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Modelo</label>
                                            <asp:TextBox ID="Modelo3" class="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Condición</label>
                                            <asp:DropDownList ID="DropDownList3" class="form-control" runat="server" SkinID="Seleccionar Estado" ToolTip="Seleccionar Estado">
                                                <asp:ListItem></asp:ListItem>
                                                <asp:ListItem>Buen Estado</asp:ListItem>
                                                <asp:ListItem>Obsoleto</asp:ListItem>
                                                <asp:ListItem>Dañado</asp:ListItem>
                                                <asp:ListItem>Descartado</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </td>
                                <th class="text-center" style="width: 90px;">
                                    <button runat="server" id="addtb3" onclick="Habilitartab4();" type="button" class="btn btn-success btn-xs"><span class="glyphicon glyphicon-plus"></span></button>
                                </th>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <button runat="server" id="delltb3" type="button" onclick="Desabilitartab4();" class="btn btn-danger btn-xs"><span class="glyphicon glyphicon-minus"></span></button>
                                </td>
                            </tr>
                        </tbody>
                        <tbody runat="server" id="tbbody4" class="container-items tableForm">
                            <tr class="controls">
                                <td class="modal-xl-2">
                                    <div class="form-group required">
                                        <label for="ex2">Activo</label>
                                        <div class="input-group col-xl-3">
                                            <asp:TextBox ID="activo4" class="form-control" placeholder="Buscar Activo..." runat="server"></asp:TextBox>
                                            <span class="input-group-btn">
                                                <button runat="server" id="BuscarA4" class="btn btn-default" type="button"><span class="fa fa-search"></span></button>

                                                <button class="btn btn-default" onclick="limpiar4();" type="button"><span class="fa fa-remove"></span></button>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="form-group required">
                                        <div class="col-xl-3">
                                            <label for="ex2">Descripción</label>
                                            <asp:TextBox ID="Descripcion4" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Marca</label>
                                            <asp:TextBox ID="Marca4" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Serie</label>
                                            <asp:TextBox ID="serie4" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Modelo</label>
                                            <asp:TextBox ID="Modelo4" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Condición</label>
                                            <asp:DropDownList ID="DropDownList4" placeholder="Seleccionar Estado" class="form-control" runat="server" SkinID="Seleccionar Estado" ToolTip="Seleccionar Estado">
                                                <asp:ListItem></asp:ListItem>
                                                <asp:ListItem>Buen Estado</asp:ListItem>
                                                <asp:ListItem>Obsoleto</asp:ListItem>
                                                <asp:ListItem>Dañado</asp:ListItem>
                                                <asp:ListItem>Descartado</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </td>
                                <th class="text-center" style="width: 90px;">
                                    <button runat="server" id="addtb4" onclick="Habilitartab5();" type="button" class="btn btn-success btn-xs"><span class="glyphicon glyphicon-plus"></span></button>
                                </th>
                                <td class="text-center vcenter" style="width: 90px;">
                                    <button runat="server" id="delltb4" type="button" onclick="Desabilitartab5();" class="btn btn-danger btn-xs"><span class="glyphicon glyphicon-minus"></span></button>
                                </td>
                            </tr>
                        </tbody>
                        <tbody runat="server" id="tbbody5" class="container-items tableForm">
                            <tr class="controls">
                                <td class="modal-xl-2">
                                    <div class="form-group required">
                                        <label for="ex2">Activo</label>
                                        <div class="input-group col-xl-3">
                                            <asp:TextBox ID="activo5" class="form-control" placeholder="Buscar Activo..." runat="server"></asp:TextBox>
                                            <span class="input-group-btn">
                                                <button runat="server" id="BuscarA5" class="btn btn-default" type="button"><span class="fa fa-search"></span></button>

                                                <button class="btn btn-default" onclick="limpiar5();" type="button"><span class="fa fa-remove"></span></button>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="form-group required">
                                        <div class="col-xl-3">
                                            <label for="ex2">Descripción</label>
                                            <asp:TextBox ID="Descripcion5" class="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Marca</label>
                                            <asp:TextBox ID="Marca5" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Serie</label>
                                            <asp:TextBox ID="serie5" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Modelo</label>
                                            <asp:TextBox ID="Modelo5" class="form-control" runat="server"></asp:TextBox>

                                        </div>
                                        <div class="col-xl-3">
                                            <label for="ex2">Condición</label>
                                            <asp:DropDownList ID="DropDownList5" class="form-control" runat="server" SkinID="Seleccionar Estado" ToolTip="Seleccionar Estado">
                                                <asp:ListItem></asp:ListItem>
                                                <asp:ListItem>Buen Estado</asp:ListItem>
                                                <asp:ListItem>Obsoleto</asp:ListItem>
                                                <asp:ListItem>Dañado</asp:ListItem>
                                                <asp:ListItem>Descartado</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </td>
                                <th class="text-center" style="width: 90px;">
                                    <%--                                <button runat="server" id="addtb5" onclick="Habilitartab6();" type="button" class="btn btn-success btn-xs"><span class="glyphicon glyphicon-plus"></span></button>--%>
                                </th>
                                <td class="text-center vcenter " style="width: 90px;">
                                    <button runat="server" id="delltb5" type="button" onclick="Desabilitartab6();" class="btn btn-danger btn-xs"><span class="glyphicon glyphicon-minus"></span></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>





                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h4 class="panel-title">
                                <div style="text-align: center; width: 100%;">
                                    <a style="width: 100%;" data-toggle="collapse" data-parent="#accordion" href="#collapseTwo" class=" btn btn-success" onclick="$(this).fadeOut(); $('#payInfo').fadeIn();">Continuar Con la Información de Tramite»

                                    </a>

                                </div>
                            </h4>
                        </div>
                    </div>
                    <div class="panel panel-default">
                        <div class="panel-heading">


                            <h4 class="panel-title">
                                <a data-toggle="collapse" data-parent="#accordion" href="#collapseTwo">
                                    <b>Continuar con La información del tramite</b>
                                </a>
                            </h4>

                            <%--  collapse --%>
                        </div>
                        <div id="collapseTwo" class="panel-collapse">
                            <div class="panel-body">
                                <b>La información suministrada en esta sección aparecerá detallada en el informe de impresión.</b>
                                <br>
                                <br>
                                <table class="table table-striped" style="font-weight: bold;">
                                    <tbody>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label>Detalle:</label>
                                            </td>
                                            <td>
                                                <div>
                                                    <asp:TextBox ID="Detalle" runat="server" placeholder="Detalle" CssClass="form-control" TextMode="MultiLine" BorderStyle="Solid" BorderWidth="3px" Rows="5"></asp:TextBox>

                                                </div>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label>Jefe del Departamento o Sección:</label>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="jefedeparTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">Técnico Evaluador:</td>
                                            <td>
                                                <asp:TextBox ID="tecnicoEvaluador" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">Jefe del Departamento Técnico:</td>
                                            <td>
                                                <asp:TextBox ID="jefedeldepartamentotecnico" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td style="width: 175px;">

                                                <label>Fecha:</label></td>
                                            <td>
                                                <p class="input-group-addon">
                                                    <i class="fa fa-calendar"></i>
                                                </p>
                                                <asp:TextBox type="text" ID="datepicker" class="form-control" runat="server"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="id_city">
                                                    <label for="fname">Provincia:</label></td>
                                            <td>
                                                <asp:Label ID="provincia" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Unidad Ejecutora:</td>

                                            <td>
                                                <asp:Label ID="TbxUnidadEjec" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>

                                                <label>Departamento o Sección:</label>

                                            </td>
                                            <td>
                                                <asp:Label ID="Departamentocbx" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>

                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h4 class="panel-title">
                                <div style="text-align: center;">
                                    <a data-toggle="collapse" data-parent="#accordion" href="#collapseThree" class=" btn   btn-success" id="payInfo" style="width: 100%; display: none;" onclick="$(this).fadeOut();  
                   document.getElementById('collapseThree').scrollIntoView()">Continuar con La información del tramite»</a>
                                </div>
                            </h4>
                        </div>
                    </div>
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h4 class="panel-title">
                                <a data-toggle="collapse" data-parent="#accordion" href="#collapseThree">
                                    <b>Continuar con La información del tramite</b>
                                </a>
                            </h4>
                        </div>

                        <%-- collapse --%>

                        <div id="collapseThree" class="panel-collapse">
                            <div class="panel-body">
                                <span class="payment-errors"></span>

                                <div class="form-group">

                                    <div class="form-group">
                                        <button id="Guardar" runat="server" class="btn btn-success btn-lg" style="width: 100%;" type="button" onclick="valida();">
                                            Realizar Tramite</button>
                                        <%--<asp:Button ID="Guardar" class="btn btn-success btn-lg" Style="width: 100%;" runat="server" Text="Realizar Tramite" OnClientClick="GuardarDescarte()" />--%>
                                    </div>
                                    <div class="form-group">
                                        <button id="CancelarT" class="btn  btn-danger btn-lg" style="width: 100%;" runat="server" type="button">
                                            Cancelar Tramite</button>
                                    </div>

                                    <%--   <div class="form-group">
                                        <button id="Button1" runat="server" class="btn btn-success btn-lg" style="width: 100%;" type="button" onclick="cargarIDdata()">
                                           Actualizar</button>
                              
                                    </div>--%>
                                </div>

                            </div>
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

        <!-- Modal -->
        <div class="modal fade" id="ModalImpresion" role="dialog">
            <div class="modal-dialog">

                <!-- Modal content-->
                <div class="modal-content">
                    <div class="modal-header" style="padding: 35px 50px;">
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                        <ap><span class="txttam  fa fa-check"></span>¡Correcto!</ap>
                    </div>
                    <div class="modal-body" style="padding: 40px 50px;">

                        <div class="form-group">
                            <label for="usrname">Haga clic en el botón de abajo para Generar Informe de impresión.</label>
                        </div>
                        <hr />
                           <iframe width="1024" height="600" class="responsive-iframe col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12" src=""></iframe>
                        <asp:Button class="btn btn-success btn-block" ID="ImprimirInforme" runat="server" Text="Generar Informe" PostBackUrl="~/printReports/busqueda/ImpresionEvaluacionTecConsulta.aspx" />
                        <button type="submit" class="btn btn-danger btn-block" onclick="cargarPagina();" data-dismiss="modal">Salir</button>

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

        <!-- Modal -->
        <div class="modal fade" id="myModal" role="dialog">
            <div class="modal-dialog">

                <!-- Modal content-->
                <div class="modal-content">
                    <div class="modal-header" style="padding: 35px 50px; background-color: #f39c12;">
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                        <at><span class="txttam  fa fa-cog"></span>¡Advertencia!</at>
                    </div>
                    <div class="modal-body" style="padding: 40px 50px;">

                        <div class="form-group">
                            <label for="usrname">¿Desea cancelar el tramite o continuar?.</label>
                        </div>

                        <hr />
                        <button type="submit" class="btn btn-success btn-block" data-dismiss="modal">Continuar</button>
                        <%--                        <asp:Button CssClass="btn btn-danger btn-block" ID="CancelTramite" OnClientClick="cargarPagina();" runat="server" Text="Cancelar Tramite" />--%>
                        <asp:Button class="btn btn-danger btn-block" ID="CancelarTramite" runat="server" Text="Cancelar Tramite" PostBackUrl="/service/pages/tramites/consultas/ConsultaEvaluacion.aspx" />

                    </div>
                    <%--                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger btn-default pull-left" data-dismiss="modal"><span class="glyphicon glyphicon-remove"></span>Salir</button>

                    </div>--%>
                </div>
            </div>


            <script>
                $(document).ready(function () {
                    $("#<%=CancelarT.ClientID %>").click(function () {
                        $("#myModal").modal();
                    });
                });
            </script>


            <%-- FIN DE CODIGO --%>

            <%-- FINAL DEL PROGRAMA --%>
        </div>
        <!-- jQuery 3 -->
        <script src="/bower_components/jquery/dist/jquery.min.js"></script>
    </div>
</asp:Content>
