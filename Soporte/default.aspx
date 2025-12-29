<%@ Page Title="" Language="vb" EnableEventValidation="false" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="default.aspx.vb" Inherits="SoporteVersion_2.Soporte" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
    <link href="/bower_components/morris.js/morris.css" rel="stylesheet" />
    <link rel="stylesheet" href="/plugins/bootstrap-slider/slider.css">
    <cc1:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </cc1:ToolkitScriptManager>
    <section class="content-header">
        <h1>Dashboard
        <small>Version 2.0</small>
        </h1>
        <ol class="breadcrumb">
            <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
            <li class="active">Dashboard</li>
        </ol>
    </section>
    <div class="row">
        <div class="col-md-12">
            <div class="box">
                <div class="box-header with-border">
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                        <h1 style="text-align: center">Bienvenidos al sistema integral de procesos de Soporte técnico de Veraguas </h1>
                        <table style="width: 100%; float: left">
                            <tr>
                                <td style="width: 600px; text-align: justify">
                                    <ul>
                                        <li>
                                            <blockquote>
                                                <strong>
                                                    <em>En este sistema encontraras algunos de los procesos más destacados que nos facilitaran una mayor comodidad para realizar trámites, consultar información,&nbsp; seguimientos de trabajos, controladores y software... podremos realizar funciones de una manera más cómoda.
                                                    <br />
                                                    <br />
                                                    Realizado por el equipo de Soporte Técnico Coordinación Caja de Seguro Social de Veraguas. 
                                                    </em>
                                                </strong>
                                            </blockquote>
                                        </li>
                                    </ul>
                                </td>
                                <td>&nbsp;
                                <div style="text-align: center">
                                <img src="/imagenes/team.png" style="width: 300px; height: 274px" />
                                </div>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="info-box">
                <span class="info-box-icon bg-aqua"><i class="ion ion-ios-gear-outline"></i></span>
                <div class="info-box-content">
                    <span class="info-box-text">Activos registrados</span>
                    <span runat="server" id="TotalActivos" class="info-box-number">90<small>%</small></span>
                </div>
                <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
        </div>
        <!-- /.col -->
        <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="info-box">
                <span class="info-box-icon bg-red"><i class="fa fa-edit"></i></span>
                <div class="info-box-content">
                    <span class="info-box-text">Activos Evaluados</span>
                    <span runat="server" id="TotalActEvaluados" class="info-box-number">41,410</span>
                </div>
                <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
        </div>
        <!-- /.col -->
        <!-- fix for small devices only -->
        <div class="clearfix visible-sm-block"></div>
        <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="info-box">
                <span class="info-box-icon bg-green"><i class="ion ion-ios-filing"></i></span>
                <div class="info-box-content">
                    <span class="info-box-text">Activos Descartados</span>
                    <span runat="server" id="TotalActDescarte" class="info-box-number">760</span>
                </div>
                <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
        </div>
        <!-- /.col -->
        <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="info-box">
                <span class="info-box-icon bg-yellow"><i class="ion ion-ios-people-outline"></i></span>

                <div class="info-box-content">
                    <span class="info-box-text">Total de Post Del Foro</span>
                    <span runat="server" id="TotalPost" class="info-box-number">2,000</span>
                </div>
                <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
        </div>
        <!-- /.col -->
    </div>
    <div class="box-header with-border">
    </div>

    <div class="box-header with-border">
    </div>
    <div class="box box-info">
        <div class="box-header with-border">
            <h3 class="box-title">Inventario de Registro de Activo                      
                <asp:DropDownList ID="Fechas" onchange="regsitrar()" CssClass="form-control" runat="server">
                </asp:DropDownList>
                <cc1:CascadingDropDown ID="CascadingDropDown1" TargetControlID="Fechas"
                    ServicePath="/WebService/WebServiceACTIVOS.asmx" ServiceMethod="GetAÑOS" runat="server"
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


    <script src="/bower_components/raphael/raphael.min.js"></script>
    <script src="/bower_components/morris.js/morris.min.js"></script>
    <!-- FastClick -->
    <script type="text/javascript">
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "/WebService/grafica.asmx/GetPiechartData",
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
                   // alert("Seleccionar Año Para Graficar Datos");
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
                url: "/WebService/grafica.asmx/GetPiechartData",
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
                   // alert("Seleccionar Año Para Graficar Datos");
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
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
</asp:Content>

