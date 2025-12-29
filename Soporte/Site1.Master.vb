Public Class Site1
    Inherits System.Web.UI.MasterPage
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Private Sub MOSTRAR_User()
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_PERSONAL_USUARIO", Session("valor")).Tables(0)
            Etiqueta.InnerHtml = "Bienvenido(a), " + TblDet.Rows(0).Item("personal").ToString
            nombrePanel.InnerText = TblDet.Rows(0).Item("personal").ToString
            nombrePanel2.InnerText = TblDet.Rows(0).Item("personal").ToString
            correoPanel.InnerText = Session("valor") + "@css.gob.pa"


        Catch ex As Exception
            FormsAuthentication.SignOut()
            FormsAuthentication.RedirectToLoginPage()
        End Try
    End Sub
    Private Sub Validacion()
        Try
            Dim Rango As String
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            Rango = Tbl.Rows(0).Item("privilegios").ToString
            If Rango = "Administrador" Then
                'ControlAcceso.Visible = True
                'Otros.Visible = True
            Else
                'ControlAcceso.Visible = False
                'Otros.Visible = False
                'Response.Redirect("error.aspx", True)
            End If
        Catch ex As Exception

        End Try
    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Not IsPostBack Then
            ' Validate initially to force the asterisks
            ' to appear before the first roundtrip.
            MOSTRAR_User()
        End If
    End Sub
    Public Sub LoginLink_OnClick(sender As Object, args As EventArgs) Handles LogoutU.ServerClick
        FormsAuthentication.SignOut()
        FormsAuthentication.RedirectToLoginPage()
    End Sub
End Class