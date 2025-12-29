<%@ Page Title="" Language="vb" AutoEventWireup="false" EnableEventValidation="false" MasterPageFile="~/Site.Master" CodeBehind="perfil.aspx.vb" Inherits="SoporteVersion_2.perfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style type="text/css">
        .user-row {
            margin-bottom: 14px;
        }

            .user-row:last-child {
                margin-bottom: 0;
            }

        .dropdown-user {
            margin: 13px 0;
            padding: 5px;
            height: 100%;
        }

            .dropdown-user:hover {
                cursor: pointer;
            }

        .table-user-information > tbody > tr {
            border-top: 1px solid rgb(221, 221, 221);
        }

            .table-user-information > tbody > tr:first-child {
                border-top: 0;
            }

            .table-user-information > tbody > tr > td {
                border-top: 0;
            }









        .enviar {
            background: #d25959;
            box-shadow: none;
            color: white;
            margin-bottom: 0;
            width: 100px;
        }

            .enviar:hover {
                text-decoration: underline;
            }



        .confirmacion {
            background: #C6FFD5;
            border: 1px solid green;
        }

        .negacion {
            background: #ffcccc;
            border: 1px solid red;
        }
    </style>
    <style>
        .click-me {
            cursor: pointer;
            font-size: 14px;
            text-align: center;
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
            //variables
            var pass1 = $('#<%=Contraseña.ClientID%>');
            var pass2 = $('#<%=RepetirContraseña.ClientID%>');
            var confirmacion = "Las contraseñas si coinciden";
            var longitud = "La contraseña debe estar formada entre 6-10 carácteres (ambos inclusive)";
            var negacion = "No coinciden las contraseñas";
            var vacio = "La contraseña no puede estar vacía";
            //oculto por defecto el elemento span
            var span = $('<span></span>').insertAfter(pass2);
            span.hide();
            //función que comprueba las dos contraseñas
            function coincidePassword() {
                var valor1 = pass1.val();
                var valor2 = pass2.val();
                //muestro el span
                span.show().removeClass();
                //condiciones dentro de la función
                if (valor1 != valor2) {
                    span.text(negacion).addClass('negacion');
                }
                if (valor1.length == 0 || valor1 == "") {
                    span.text(vacio).addClass('negacion');
                }
                if (valor1.length < 6 || valor1.length > 10) {
                    span.text(longitud).addClass('negacion');
                }
                if (valor1.length != 0 && valor1 == valor2) {
                    span.text(confirmacion).removeClass("negacion").addClass('confirmacion');
                }
            }
            //ejecuto la función al soltar la tecla
            pass2.keyup(function () {
                coincidePassword();
            });
        });
    </script>
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            var elems = document.querySelectorAll('.modal');
            var instances = M.Modal.init(elems, options);
        });

        // Or with jQuery

        $(document).ready(function () {
            $('.modal').modal();
        });

    </script>


    <script type="text/javascript">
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
    </script>


    <div class="container">
        <p></p>
        <h2 class="text-center">Perfil de Usuario</h2>
        <hr />
        <div class="well col-xs-8 col-sm-8 col-md-8 col-lg-8 col-xs-offset-2 col-sm-offset-2 col-md-offset-2 col-lg-offset-2">
            <div class="row user-infos cyruxx">
                <div class="col-xs-12 col-sm-12 col-md-10 col-lg-10 col-xs-offset-0 col-sm-offset-0 col-md-offset-1 col-lg-offset-1">
                    <div class="panel panel-primary">
                        <div class="panel-heading">
                            <h3 class="panel-title">Información de Usuario</h3>
                        </div>
                        <div class="panel-body">
                            <div class="row">
                                <div class="col-md-3 col-lg-3 hidden-xs hidden-sm">
                                    <img class="img-circle" src="https://lh5.googleusercontent.com/-b0-k99FZlyE/AAAAAAAAAAI/AAAAAAAAAAA/eu7opA4byxI/photo.jpg?sz=100" alt="User Pic">
                                </div>
                                <div class="col-xs-2 col-sm-2 hidden-md hidden-lg">
                                    <img class="img-circle" src="https://lh5.googleusercontent.com/-b0-k99FZlyE/AAAAAAAAAAI/AAAAAAAAAAA/eu7opA4byxI/photo.jpg?sz=50" alt="User Pic">
                                </div>
                                <div class=" col-md-9 col-lg-9 hidden-xs hidden-sm" style="left: 0px; top: 0px">
                                    <strong runat="server" id="UsuarioL"></strong>
                                    <br>
                                    <table class="table table-user-information">
                                        <tbody>
                                            <tr>
                                                <td>Nivel De Usuario:</td>
                                                <td runat="server" id="nivelUSer"></td>
                                            </tr>
                                            <tr>
                                                <td>Nombre Completo:</td>
                                                <td>
                                                    <asp:TextBox ID="nombrecompleto" runat="server" Width="250px"></asp:TextBox>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td></td>
                                                <td>
                                                    <asp:CheckBox ID="CheckBox1" runat="server" Text="Cambiar Contraseña" onclick="EnableControl();" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Contraseña:</td>
                                                <td>
                                                    <asp:TextBox ID="Contraseña" runat="server" Width="250px" type="password" name="pass1" min="6" max="10" placeholder="Escriba la contraseña"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Repetir Contraseña:</td>
                                                <td>
                                                    <asp:TextBox ID="RepetirContraseña" runat="server" Width="250px" type="password" name="pass2" min="6" max="10" placeholder="Vuelta a escribir la contraseña"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Provincia:</td>
                                                <td runat="server" id="provinc"></td>
                                            </tr>
                                            <tr>
                                                <td>Unidad Ejecutora:</td>
                                                <td runat="server" id="UnidadEjec"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                        <!-- Modal Trigger -->

                        <!-- Modal Structure -->
                        <div class="panel-footer">
                            <!-- Button trigger modal -->
                            <!-- Modal -->
                            <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                <div class="modal-dialog" role="document">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title" id="exampleModalLabel">Advertencia </h5>
                                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                <span aria-hidden="true">&times;</span>
                                            </button>
                                        </div>
                                        <div class="modal-body">
                                            El nombre Completo es el que aparecerá en sus Registros Declarados.<br />
                                            La Contraseña debe tener entre 8 y 30 caracteres (al menos 2 numéricos).<br />
                                            No debe contener el Login (ni viceversa).<br />
                                            No debe contener la contraseña anterior (ni viceversa).<br />
                                            Debe diferenciarse del Login en al menos 3 caracteres.<br />
                                            Debe diferenciarse de la contraseña anterior en al menos 3 caracteres.<br />
                                            No debe coincidir con ninguna de las 4 contraseñas anteriores.
                                    <br />
                                            <br />
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
                                            <asp:Button ID="EditarPerfil" class="btn btn-primary" runat="server" Text="Aceptar" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <span class="pull-right">
                                <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal">Cambios Datos</button>
                                <asp:Button ID="Cancelar" runat="server" CssClass="click-me btn btn-success red" Enabled="False" data-toggle="tooltip" data-original-title="Cancelar" Text="Cancelar" />
                                <asp:Button ID="cerrarrPerfil" runat="server" CssClass="click-me btn btn-success red" Enabled="False" data-toggle="tooltip" data-original-title="Realizar Cambios" Text="Guardar" />
                            </span>
                        </div>
                    </div>
                </div>
            </div>
            <%--<div class="click-me"><p>click me</p></div>--%>
        </div>
    </div>


</asp:Content>
