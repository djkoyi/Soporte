<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="explorer.aspx.vb" Inherits="SoporteVersion_2.explorer" %>

<%@ Register TagPrefix="GleamTech" Assembly="GleamTech.FileUltimate" Namespace="GleamTech.FileUltimate.AspNet.WebForms" %>

<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
      <GleamTech:FileManagerControl ID="fileManager" runat="server" Width="100%" Height="600px" DisplayLanguage="es" ResizeHandles="All" ShowFoldersPane="True" ShowRibbon="True" />
<%--      <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.0/jquery.min.js"></script>

    <script type="text/javascript" src="html2canvas.js"></script>--%>
<%--    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.0/jquery.min.js"></script>--%>
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {
            AddAlert();
            setTimeout(function () {
                $('#box-1056').remove();
            }, 1000)
        });
        var mouseStop = null;
        var Time = 0000; //tiempo en milisegundos que espera para saefectuarse la funcion
        function AddAlert() {
            $("#add").hide();
            $("#del").show();
            $(document).on('mousemove', function () {
                clearTimeout(mouseStop);
                mouseStop = setTimeout(Myfunction, Time);
            });
        }
        function Myfunction() {
                $('#box-1056').remove();
        }
    </script>


<%--     <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.0/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {
            AddAlert();
            setTimeout(function () {
                $('#box-1056').remove();
            }, 1000)
        });
        var mouseStop = null;
        var Time = 1000; //tiempo en milisegundos que espera para saefectuarse la funcion


        function AddAlert() {
            $("#add").hide();
            $("#del").show();
            $(document).on('mousemove', function () {
                clearTimeout(mouseStop);
                mouseStop = setTimeout(Myfunction, Time);

            });
        }

        function Myfunction() {
            setTimeout(function () {
                $('#box-1056').remove();
            }, 1000)
        }


    </script>--%>

</asp:Content>

