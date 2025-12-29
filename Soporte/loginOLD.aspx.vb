Imports System.Web.UI.WebControls
Public Class login
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub Login1_Authenticate(ByVal sender As Object, ByVal e As AuthenticateEventArgs)

        Try
            If IsPostBack Then

                Dim validado As Boolean
                TblDet = objQuery.MostraDatos("sp_Consulta_validacion_usuario", Login1.UserName).Tables(0)
                validado = (TblDet.Rows(0).Item("Estado"))

                If validado = True Then
                    If Autentificacion.Autenticar(Login1.UserName, Funciones.SHA1(Login1.Password)) Then
                        FormsAuthentication.RedirectFromLoginPage(Login1.UserName, Login1.RememberMeSet)
                        Session("valor") = Login1.UserName
                    End If
                Else

                End If
            End If

        Catch ex As Exception

        End Try

    End Sub
End Class