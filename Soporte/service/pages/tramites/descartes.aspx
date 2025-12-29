<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="descartes.aspx.vb" Inherits="SoporteVersion_2.descartes" %>

<%@ Register Assembly="DevExpress.Web.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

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
    <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
            if (document.getElementById("<%=provincia.ClientID %>").value == "") {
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
            }

            if (document.getElementById("<%=datepicker.ClientID %>").value == "") {
                msg += "- Fecha \n";
                ok = false;
            }

            if (document.getElementById("<%=jefedeparTextBox1.ClientID %>").value == "") {
                msg += "- Jefe De Departamento \n";
                ok = false;
            }
            if (document.getElementById("<%=jefedepartinfoTextBox1.ClientID %>").value == "") {
                msg += "- Revisado por el Jefe del Departamento Técnico \n";
                ok = false;
            }
            if (document.getElementById("<%=jefedeunidadejecutoraTextBox1.ClientID %>").value == "") {
                msg += "- Jefe de la Unidad Ejecutora Solicitante del Descarte \n";
                ok = false;
            }
            if (document.getElementById("<%=jefedireccionTextBox1.ClientID %>").value == "") {
                msg += "- Nombre del Director Nacional / Director Institucional \n";
                ok = false;
            }

            if (ok == false)
                alert(msg);


            if (ok == true) {
                //alert("correcto");
                GuardarDescarte();
                reload();
                modalVisor();

            }
        }

    </script>
    <script>
        $(function () {
            //Date picker
            $('#<%=datepicker.ClientID%>').datepicker({
                format: "yyyy-mm-dd",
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
                url: '/WebService/WebServiceDESCARTE.asmx/Getnumerodedescartes',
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
                url: '/WebService/WebServiceDESCARTE.asmx/Getnumerodedescartes',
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
            Swal.fire(
                'Buen trabajo!',
                'Se ha limpiado con exito!',
                'success'
            )
            limpiar1();
            limpiar2();
            limpiar3();
            limpiar4();
            limpiar5();
            document.getElementById("TOTALDEDESCARTE").innerText = "";
            document.getElementById("PROXIMOREGISTRO").innerText = "";
            document.getElementById("<%=ResultadoDescarte.ClientID %>").value = "";
            document.getElementById("<%=ResultadoVenta.ClientID %>").value = "";
<%--            document.getElementById("<%=provincia.ClientID %>").textContent = "";
            document.getElementById("<%=TbxUnidadEjec.ClientID %>").value = "";
            document.getElementById("<%=Departamentocbx.ClientID %>").value = "";--%>
            document.getElementById("<%=datepicker.ClientID %>").value = "";
            document.getElementById("<%=TbxUnidadEjec.ClientID %>").value = "";
            document.getElementById("<%=Modelo1.ClientID %>").value = "";
            document.getElementById("<%=jefedeparTextBox1.ClientID %>").value = "";
            document.getElementById("<%=jefedepartinfoTextBox1.ClientID %>").value = "";
            document.getElementById("<%=jefedeunidadejecutoraTextBox1.ClientID %>").value = "";
            document.getElementById("<%= jefedireccionTextBox1.ClientID %>").value = "";
            datos.UserID = $('#<%= REGISTROConfir.ClientID %>').text();
        }
    </script>
    <script>
        function GuardarDescarte() {
            var datos = {};
            datos.numero = $('#<%=idnum.ClientID %>').val();
            datos.descarte = $('#<%=ResultadoDescarte.ClientID %>').text();
            datos.venta = $('#<%=ResultadoVenta.ClientID %>').text();

            datos.provincia = $('#<%=provincia.ClientID %>').val();
            datos.unidadejec = $('#<%=TbxUnidadEjec.ClientID %>').val();
            datos.departamento = $('#<%=Departamentocbx.ClientID %>').val();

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

            datos.jefedepartamento = $('#<%=jefedeparTextBox1.ClientID %>').val();
            datos.jefedesoporte = $('#<%=jefedepartinfoTextBox1.ClientID %>').val();
            datos.jefeunidadejecut = $('#<%=jefedeunidadejecutoraTextBox1.ClientID %>').val();
            datos.directorinsti = $('#<%= jefedireccionTextBox1.ClientID %>').val();
            datos.UserID = $('#<%= REGISTROConfir.ClientID %>').text();
            $.ajax({
                url: '/WebService/WebServiceDESCARTE.asmx/Insertar_up_Descarte',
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
        $(document).ready(function () {
            var checkdescarte = document.getElementById('radioDescarte');
            var checkventa = document.getElementById('radioVenta');
            var valor = {
                descarte: "X",
                venta: "X",
                nulo: ""
            };
            if (checkdescarte.checked) {
                checkdescarte.textContent = valor.descarte;
            } else {
                checkdescarte.textContent = valor.nulo;
            }
            if (checkventa.checked) {
                checkventa.textContent = valor.venta;
            } else {
                checkventa.textContent = valor.nulo;
            }
            document.getElementById("<%=ResultadoDescarte.ClientID %>").textContent = checkdescarte.textContent;
            document.getElementById("<%=ResultadoVenta.ClientID %>").textContent = checkventa.textContent;
        })
        function EnableControl() {
            var checkdescarte = document.getElementById('radioDescarte');
            var checkventa = document.getElementById('radioVenta');
            var valor = {
                descarte: "X",
                venta: "X",
                nulo: ""
            };
            if (checkdescarte.checked) {
                checkdescarte.textContent = valor.descarte;
            } else {
                checkdescarte.textContent = valor.nulo;
            }
            if (checkventa.checked) {
                checkventa.textContent = valor.venta;
            } else {
                checkventa.textContent = valor.nulo;
            }
            document.getElementById("<%=ResultadoDescarte.ClientID %>").textContent = checkdescarte.textContent;
            document.getElementById("<%=ResultadoVenta.ClientID %>").textContent = checkventa.textContent;
        }

        function error() {
            let timerInterval
            Swal.fire({

                title: 'Aun No se ha descartado',
                width: 600,
                timer: 3000,
                timerProgressBar: true,
                didOpen: () => {
                    Swal.showLoading()
                    const b = Swal.getHtmlContainer().querySelector('b')
                    timerInterval = setInterval(() => {
                        b.textContent = Swal.getTimerLeft()
                    }, 100)
                },
                willClose: () => {
                    clearInterval(timerInterval)
                },
                padding: '3em',
                color: '#fc0303',
                background: '#fff url()',
                backdrop: `
    rgba(252,3,3,0.4)
    url("/imagenes/monito110.gif")
    left top
    no-repeat
  `

            })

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
                        document.getElementById('ESTADO1').innerHTML = jQueryXml.find('ESTADO1').text();
                        document.getElementById('ESTADO1').innerHTML = jQueryXml.find('ESTADO1').text();
                        document.getElementById('<%=idnum.ClientID %>').innerHTML = jQueryXml.find('numero').text();
                        document.getElementById('ESTADO11').innerHTML = jQueryXml.find('ESTADO11').text();

                        $('#<%=idnum.ClientID %>').val(jQueryXml.find('numero').text());

                        if (document.getElementById('ESTADO1').innerHTML == "")
                        {
                            document.getElementById('ESTADO1').innerHTML = "Activo No Descartado.";
                        }
                        else
                        {
                            document.getElementById('ESTADO1').innerHTML = "Activo Descartado.";
                        }

                        if (document.getElementById('ESTADO11').innerHTML == "Tecnico  con registro  con fecha ") {
                            document.getElementById('ESTADO11').innerHTML = " ";
                        }
                        if (document.getElementById('ESTADO1').innerHTML == "Activo Descartado.") {
                            var divelement = document.getElementById('paramet')
                            divelement.classList.remove("hidden");
                        }
                    },
                    error: function (err) {
                        error();
                    //    alert("No existe el activo Consultado");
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
                        document.getElementById('ESTADO2').innerHTML = jQueryXml.find('ESTADO1').text();
                        document.getElementById('ESTADO22').innerHTML = jQueryXml.find('ESTADO11').text();
                        if (document.getElementById('ESTADO2').innerHTML == "") {
                            document.getElementById('ESTADO2').innerHTML = "Activo No Descartado.";
                        } else {
                            document.getElementById('ESTADO2').innerHTML = "Activo Descartado.";
                        }
                        if (document.getElementById('ESTADO22').innerHTML == "Jefe de Soporte  con registro  con fecha ") {
                            document.getElementById('ESTADO22').innerHTML = "";
                        }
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
                        if (document.getElementById('ESTADO3').innerHTML == "") {
                            document.getElementById('ESTADO3').innerHTML = "Activo No Descartado.";
                        } else {
                            document.getElementById('ESTADO3').innerHTML = "Activo Descartado.";
                        }
                        if (document.getElementById('ESTADO33').innerHTML == "Jefe de Soporte  con registro  con fecha ") {
                            document.getElementById('ESTADO33').innerHTML = "";
                        }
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
                        if (document.getElementById('ESTADO4').innerHTML == "") {
                            document.getElementById('ESTADO4').innerHTML = "Activo No Descartado.";
                        } else {
                            document.getElementById('ESTADO4').innerHTML = "Activo Descartado.";
                        }
                        if (document.getElementById('ESTADO4').innerHTML == "Jefe de Soporte  con registro  con fecha ") {
                            document.getElementById('ESTADO44').innerHTML = "";
                        }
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
                        if (document.getElementById('ESTADO5').innerHTML == "") {
                            document.getElementById('ESTADO5').innerHTML = "Activo No Descartado.";
                        } else {
                            document.getElementById('ESTADO5').innerHTML = "Activo Descartado.";
                        }
                        if (document.getElementById('ESTADO55').innerHTML == "Jefe de Soporte  con registro  con fecha ") {
                            document.getElementById('ESTADO55').innerHTML = "";
                        }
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
            document.getElementById('ESTADO1').innerHTML = "  ";
            document.getElementById('ESTADO11').innerHTML = "  ";

            document.getElementById('<%=idnum.ClientID %>').innerHTML = "  ";

            var divelement = document.getElementById('paramet')
            divelement.classList.add("hidden");
        }
        function limpiar2() {
            document.getElementById("<%=activo2.ClientID %>").value = "";
            document.getElementById("<%=Descripcion2.ClientID %>").value = "";
            document.getElementById("<%=Marca2.ClientID %>").value = "";
            document.getElementById("<%=serie2.ClientID %>").value = "";
            document.getElementById("<%=Modelo2.ClientID %>").value = "";
            document.getElementById('ESTADO2').innerHTML = " ";
            document.getElementById('ESTADO22').innerHTML = " ";
        }
        function limpiar3() {
            document.getElementById("<%=activo3.ClientID %>").value = "";
            document.getElementById("<%=Descripcion3.ClientID %>").value = "";
            document.getElementById("<%=Marca3.ClientID %>").value = "";
            document.getElementById("<%=serie3.ClientID %>").value = "";
            document.getElementById("<%=Modelo3.ClientID %>").value = "";
            document.getElementById('ESTADO3').innerHTML = " ";
            document.getElementById('ESTADO33').innerHTML = " ";
        }
        function limpiar4() {
            document.getElementById("<%=activo4.ClientID %>").value = "";
            document.getElementById("<%=Descripcion4.ClientID %>").value = "";
            document.getElementById("<%=Marca4.ClientID %>").value = "";
            document.getElementById("<%=serie4.ClientID %>").value = "";
            document.getElementById("<%=Modelo4.ClientID %>").value = "";
            document.getElementById('ESTADO4').innerHTML = " ";
            document.getElementById('ESTADO44').innerHTML = " ";
        }
        function limpiar5() {
            document.getElementById("<%=activo5.ClientID %>").value = "";
            document.getElementById("<%=Descripcion5.ClientID %>").value = "";
            document.getElementById("<%=Marca5.ClientID %>").value = "";
            document.getElementById("<%=serie5.ClientID %>").value = "";
            document.getElementById("<%=Modelo5.ClientID %>").value = "";
            document.getElementById('ESTADO5').innerHTML = " ";
            document.getElementById('ESTADO55').innerHTML = " ";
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
    <%--        <script type="text/javascript">
        function toggle_div_fun(id) {

            var divelement = document.getElementById(id);

            if (divelement.style.visibility == 'hidden')
                divelement.style.visibility = 'visible';
            else
                divelement.style.visibility = 'hidden';
        }
    </script>--%>
    <%--    <script type="text/javascript">
       document.getElementById("<%=addtb1.ClientID %>").onclick = function () { Habbilitartab1) };
       
        function Habilitartab2() {
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")
            var Ocultar = document.getElementById("<%=delltb1.ClientID %>")
            divelement.classList.remove("hidden");
            //Ocultar.disabled = true;          
        }
        function Desabilitartab2() {
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")          
            divelement.classList.add("hidden");

        }

       PARA AGREGAR Y QUITAR ESTILOS
               function Desabilitartab2() {
            var divelement = document.getElementById("<%=tbbody2.ClientID %>")
             if (divelement.style.visibility == 'visible') {
                 divelement.style.visibility = 'hidden';
                 //Ocultar.removeAttribute('disabled')
             } else {
                 divelement.style.visibility = 'hidden';
                 //Ocultar.removeAttribute('disabled')
             }
         }



          function EnableControl() {
            var tabla1 = document.getElementById('<%=tbbody1.ClientID %>');
            var add1 = document.getElementById('<%=addtb1.ClientID %>');
            var deletetb1 = document.getElementById('<%= deletetb1.ClientID %>');

    

            if (checkbox.checked) {
                txtBox1.removeAttribute('disabled');
                txtBox.removeAttribute('disabled');
            } else {
                txtBox1.disabled = true;
                txtBox.disabled = true;
            }
        }
    </script>--%>
    <%--<script type="text/javascript">
        $(function () {
            $(document).on('click', '.btn-add', function (e) {
                //alert("Adding control");
                e.preventDefault();

                var controlForm = $('form:first .tableForm'),
                    currentEntry = controlForm.find('.controls:first'),
                    newEntry = $(currentEntry.clone()).appendTo(controlForm);

                newEntry.find('.form-control').val('');


            }).on('click', '.btn-remove', function (e) {
                var thisControl = $(this).parents('tr.controls');
                //if(!thisControl.is(':first-child'))
                if (thisControl.siblings().size() > 0)
                    thisControl.remove();
                else
                    alert('Cannot remove the default');

                e.preventDefault();
                return false;
            });
        });

    </script>--%>
    <style>
        .text {
            font-size: 28px;
            font-family: helvetica;
            font-weight: bold;
            color: #FF0000;
            text-transform: uppercase;
        }

        .parpadea {
            animation-name: parpadeo;
            animation-duration: 1s;
            animation-timing-function: linear;
            animation-iteration-count: infinite;
            -webkit-animation-name: parpadeo;
            -webkit-animation-duration: 1s;
            -webkit-animation-timing-function: linear;
            -webkit-animation-iteration-count: infinite;
        }

        @-moz-keyframes parpadeo {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @-webkit-keyframes parpadeo {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @keyframes parpadeo {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%=traerlink.ClientID %>').click(function () {
                    let timerInterval
                    Swal.fire({

                        title: 'Realizando Busqueda!',
                        width: 600,
                        timer: 3000,
                        timerProgressBar: true,
                        didOpen: () => {
                            Swal.showLoading()
                            const b = Swal.getHtmlContainer().querySelector('b')
                            timerInterval = setInterval(() => {
                                b.textContent = Swal.getTimerLeft()
                            }, 100)
                        },
                        willClose: () => {
                            clearInterval(timerInterval)
                        },
                        padding: '3em',
                        color: '#716add',
                        background: '#fff url()',
                        backdrop: `
    rgba(0,0,123,0.4)
    url("/imagenes/mono.gif")
    left top
    no-repeat
  `

                    })


                    var numactivo = $('#<%=idnum.ClientID %>').val();
                    $.ajax({
                        url: '/WebService/WebServiceDESCARTE.asmx/GetDatosDescartes',
                        data: { numero: numactivo },
                        method: 'post',
                        dataType: 'xml',
                        success: function (data) {
                            var jQueryXml = $(data);

            <%--            $('#<%=provincia.ClientID %>').html(jQueryXml.find('provincia'));
                        $('#<%=TbxUnidadEjec.ClientID %>').html(jQueryXml.find('unidadejec'));
                        $('#<%=Departamentocbx.ClientID %>').html(jQueryXml.find('departamento'));--%>
                   <%--     $('#<%=datepicker.ClientID %>').html(jQueryXml.find('fecha'));--%>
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

                        $('#<%=jefedeparTextBox1.ClientID %>').val(jQueryXml.find('jefedepartamento').text());
                        $('#<%=jefedepartinfoTextBox1.ClientID %>').val(jQueryXml.find('jefedesoporte').text());
                        $('#<%=jefedeunidadejecutoraTextBox1.ClientID %>').val(jQueryXml.find('jefeunidadejecut').text());
                        $('#<%= jefedireccionTextBox1.ClientID %>').val(jQueryXml.find('directorinsti').text());

                    },
                    error: function (err) {
                
                        error();
             
                    }
                });

                });
            });
    </script>
    <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </cc1:ToolkitScriptManager>
    <div class="user-infos cyruxx">
        <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
            <div class="panel panel-primary">
                <div class="panel-heading">
                    <h3 class="panel-title">Descartes</h3>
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
                                        <h4 class="list-group-item-heading">Descarte de Bienes</h4>
                                        <p class="list-group-item-text">Formulario Web para la creación descartes.</p>
                                        <p class="list-group-item-text">Total de descartes realizados: <span id="TOTALDEDESCARTE"></span></p>
                                        <p class="list-group-item-text">Nuevo Registro: <span id="PROXIMOREGISTRO"></span></p>
                                        <p class="list-group-item-text">
                                            ID de Tramite: 
                                            <asp:Label ID="REGISTROConfir" runat="server" Text="Label"></asp:Label>
                                        </p>
                                        <p class="list-group-item-text">
                                            Registro:                                          
                                                <asp:Label ID="idnum" runat="server" Text=""></asp:Label>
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
                                        <div>
                                            <label class="parpadea text" id="ESTADO1"></label>
                                            <hr>
                                            <br>
                                            <label class="text-sm-left card-text" style="width: 38rem;" id="ESTADO11"></label>
                                            <hr>
                                            <br>
                                            <span id="paramet" class="input-group-btn hidden">
                                                <dx:ASPxButton ID="traerlink" class="btn btn-default" UseSubmitBehavior="false" AutoPostBack="false" runat="server" Text="consultar registro"></dx:ASPxButton>
                                                <dx:ASPxButton ID="ASPxButton1" class="btn btn-default" ClientSideEvents-Click="LimpiarDescarte();" UseSubmitBehavior="False" AutoPostBack="False" runat="server" Text="Limpiar">
                                                    <ClientSideEvents Click="function(s, e) {LimpiarDescarte();}"></ClientSideEvents>
                                                </dx:ASPxButton>
                                            </span>
                                            <%--          <asp:HyperLink ID="HyperLink1"  runat="server"></asp:HyperLink>--%>
                                            <%--                                        <asp:Button ID="traerlink" class="btn btn-default hidden" runat="server" Text="consultar registro" UseSubmitBehavior="false" AutoPostBack="false" />--%>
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
                                        <div>
                                            <label class="parpadea text" id="ESTADO2"></label>
                                            <hr>
                                            <br>
                                            <label class="text-sm-left card-text" style="width: 38rem;" id="ESTADO22"></label>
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
                                        <div>
                                            <label class="parpadea text" id="ESTADO3"></label>
                                            <hr>
                                            <br>
                                            <label class="text-sm-left card-text" style="width: 38rem;" id="ESTADO33"></label>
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
                                        <div>
                                            <label class="parpadea text" id="ESTADO4"></label>
                                            <hr>
                                            <br>
                                            <label class="text-sm-left card-text" style="width: 38rem;" id="ESTADO44"></label>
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
                                        <div>
                                            <label class="parpadea text" id="ESTADO5"></label>
                                            <hr>
                                            <br>
                                            <label class="text-sm-left card-text" style="width: 38rem;" id="ESTADO55"></label>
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
                            <%--            <h4 class="panel-title">
                                <div style="text-align: center; width: 100%;">
                                    <a style="width: 100%;" data-toggle="collapse" data-parent="#accordion" href="#collapseTwo" class=" btn btn-success" onclick="$(this).fadeOut(); $('#payInfo').fadeIn();">Continuar Con la Información de Tramite»

                                    </a>

                                </div>
                            </h4>--%>
                        </div>
                    </div>
                    <div class="panel panel-default">
                        <div class="panel-heading">


                            <%--                            <h4 class="panel-title">
                                <a data-toggle="collapse" data-parent="#accordion" href="#collapseTwo">
                                    <b>Continuar con La información del tramite</b>
                                </a>
                            </h4>--%>

                            <%--  collapse --%>
                        </div>
                        <div id="collapseTwo" class="panel-collapse ">
                            <div class="panel-body">
                                <b>La información suministrada en esta sección aparecerá detallada en el informe de impresión.</b>
                                <br>
                                <br>
                                <table class="table table-striped" style="font-weight: bold;">
                                    <tbody>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="id_email">Jefe del Departamento Solicitante:</label>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="jefedeparTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">Revisado por el Jefe del Departamento Técnico<label for="id_first_name">:</label></td>
                                            <td>
                                                <asp:TextBox ID="jefedepartinfoTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">Jefe de la Unidad Ejecutora Solicitante del Descarte<label for="id_last_name">:</label></td>
                                            <td>
                                                <asp:TextBox ID="jefedeunidadejecutoraTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="id_address_line_1">
                                                    <label for="lname">Nombre del Director Nacional / Director Institucional:</label>
                                                </label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="jefedireccionTextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label for="id_address_line_2">
                                                    <label for="fname"><span class="auto-style25">Fecha</span></label>:</label>

                                            </td>
                                            <td>
                                                <%--            <div class="input-group date">
                                                    <div class="input-group-addon">
                                                        <i class="fa fa-calendar"></i>
                                                    </div>
                                                    <asp:TextBox type="text" ID="datepicker" class="form-control" runat="server"></asp:TextBox>
                                                </div>--%>
                                                <asp:TextBox type="text" ID="datepicker" class="form-control" runat="server"></asp:TextBox>

                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="id_city">
                                                    <label for="fname"><span class="auto-style25">Provincia</span></label>:</label>

                                            </td>
                                            <td>
                                                <asp:DropDownList ID="provincia" CssClass="form-control" runat="server">
                                                </asp:DropDownList>
                                                <cc1:CascadingDropDown ID="cdlCountries" TargetControlID="provincia" PromptText="Seleccionar Provincia"
                                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetProvincia" runat="server"
                                                    Category="ProvinciaId" LoadingText="cargando..." />

                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="lname"><span class="auto-style25">Unidad Ejecutora</span></label>:

                                            </td>

                                            <td>
                                                <asp:DropDownList ID="TbxUnidadEjec" CssClass="form-control" runat="server">
                                                </asp:DropDownList>
                                                <cc1:CascadingDropDown ID="cdlStates" TargetControlID="TbxUnidadEjec" PromptText="Seleccionar Unidad Ejecutora"
                                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="GetUnidadEjecutora" runat="server"
                                                    Category="ueId" ParentControlID="provincia" LoadingText="cargando..." />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 175px;">
                                                <label for="id_postalcode">
                                                    <label for="fname"><span class="auto-style25">Departamento o Sección</span></label>:</label>
                                            </td>
                                            <td>
                                                <asp:DropDownList ID="Departamentocbx" CssClass="form-control" runat="server">
                                                </asp:DropDownList>
                                                <cc1:CascadingDropDown ID="cdlCities" TargetControlID="Departamentocbx" PromptText="Seleccionar Departamento"
                                                    PromptValue="" ServicePath="/WebService/WebServiceDESCARTE.asmx" ServiceMethod="Getdepartamento" runat="server"
                                                    Category="departamentoId" ParentControlID="TbxUnidadEjec" LoadingText="cargando..." />
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <%--              <h4 class="panel-title">
                                <div style="text-align: center;">
                                    <a data-toggle="collapse" data-parent="#accordion" href="#collapseThree" class=" btn   btn-success" id="payInfo" style="width: 100%; display: none;" onclick="$(this).fadeOut();  
                   document.getElementById('collapseThree').scrollIntoView()">Continuar con La información del tramite»</a>
                                </div>
                            </h4>--%>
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

                        <div id="collapseThree" class="panel-collapse ">
                            <div class="panel-body">
                                <span class="payment-errors"></span>
                                <fieldset>
                                    <legend>Seleccione el tipo de Tramite</legend>
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label" for="card-holder-name">
                                            Descarte
                                        </label>
                                        <div class="col-sm-9">
                                            <div class="radio">
                                                <label>
                                                    <input type="radio" name="optionsRadios" onchange="EnableControl();" id="radioDescarte" value="option1" checked>
                                                    Opción de Descarte
                   
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label" for="card-number">
                                            Venta
                                        </label>
                                        <div class="col-sm-9">

                                            <div class="radio">
                                                <label>
                                                    <input type="radio" onchange="EnableControl();" name="optionsRadios" id="radioVenta" value="option2">
                                                    Opción de Venta

                                                </label>
                                            </div>


                                            <div class="form-group">
                                                <div class="col-sm-offset-3 col-sm-9">
                                                </div>
                                            </div>
                                        </div>
                                        <asp:Label ID="ResultadoDescarte" Style="display: none" runat="server" Text="AAA"></asp:Label>
                                        <asp:Label ID="ResultadoVenta" Style="display: none" runat="server" Text="AA"></asp:Label>
                                        <%--   <a runat="server" style="display: none" id="ResultadoDescarte"></a>
                                        <a runat="server" style="display: none" id="ResultadoVenta"></a>--%>
                                </fieldset>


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
                       
                          <iframe id="iframeid" width="100%" height="400px" class="responsive-iframe" ></iframe>

                        
                        <button type="submit" class="btn btn-danger btn-block" onclick="cargarPagina();" data-dismiss="modal">Salir</button>

                    </div>
                    <%--                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger btn-default pull-left" data-dismiss="modal"><span class="glyphicon glyphicon-remove"></span>Salir</button>

                    </div>--%>
                </div>

            </div>
        </div>

                <script>
                    function reload() {
                        document.getElementById('iframeid').src += '/printReports/DescarteReporte.aspx';
                    }
                </script>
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
                        <button type="submit" class="btn btn-danger btn-block" onclick="cargarPagina();" data-dismiss="modal">Cancelar Tramite</button>

                    </div>
                    <%--                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger btn-default pull-left" data-dismiss="modal"><span class="glyphicon glyphicon-remove"></span>Salir</button>

                    </div>--%>
                </div>

            </div>
        </div>


        <script>
            $(document).ready(function ()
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

</asp:Content>
