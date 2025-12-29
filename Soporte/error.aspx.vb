Public Class _error
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Private Sub Validacion()
        Try
            Dim Rango As String
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            Rango = Tbl.Rows(0).Item("privilegios").ToString
            If Rango = "Administrador" Then
                Response.Redirect("/default.aspx", True)
            Else

            End If
        Catch ex As Exception

        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Validacion()
    End Sub
End Class