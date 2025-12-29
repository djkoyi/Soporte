Public Class perfil
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Private Sub MOSTRAR_User()
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            nivelUSer.InnerText = TblDet.Rows(0).Item("privilegios").ToString
            nombrecompleto.Text = TblDet.Rows(0).Item("personal").ToString
            provinc.InnerText = TblDet.Rows(0).Item("provincia").ToString
            UnidadEjec.InnerText = TblDet.Rows(0).Item("ue").ToString
            UsuarioL.InnerText = Session("valor")
        Catch ex As Exception
        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            MOSTRAR_User()
        End If
        nombrecompleto.Enabled = False
        Contraseña.Enabled = False
        RepetirContraseña.Enabled = False
        cerrarrPerfil.Enabled = False
        CheckBox1.Enabled = False
    End Sub
    Protected Sub EditarPerfil_Click(sender As Object, e As EventArgs) Handles EditarPerfil.Click
        Cancelar.Enabled = True
        nombrecompleto.Enabled = True
        CheckBox1.Enabled = True
        cerrarrPerfil.Enabled = True
        If CheckBox1.Checked = True Then
            Contraseña.Enabled = True
            RepetirContraseña.Enabled = True
        Else

        End If

    End Sub
    Protected Sub cerrarrPerfil_Click(sender As Object, e As EventArgs) Handles cerrarrPerfil.Click
        If CheckBox1.Checked = True Then
            objQuery.AgregarDatos("SP_UPDATE_usuario", Session("valor"),
                              Funciones.SHA1(RepetirContraseña.Text),
                                          nombrecompleto.Text)
            'UnidadEjec.InnerText,
            '                              provinc.InnerText)
            nombrecompleto.Enabled = False
            Contraseña.Enabled = False
            RepetirContraseña.Enabled = False
            RepetirContraseña.Text = String.Empty
            Contraseña.Text = String.Empty
            cerrarrPerfil.Enabled = False
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Actualizado Correctamente! " & "');", True)
        Else
            objQuery.AgregarDatos("SP_UPDATE_usuario_sin_contrasena", Session("valor"),
                                          nombrecompleto.Text)
            'UnidadEjec.InnerText,
            'provinc.InnerText

            nombrecompleto.Enabled = False
            Contraseña.Enabled = False
            RepetirContraseña.Enabled = False
            RepetirContraseña.Text = String.Empty
            Contraseña.Text = String.Empty
            cerrarrPerfil.Enabled = False
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Actualizado Correctamente! " & "');", True)

        End If

    End Sub

    Protected Sub Cancelar_Click(sender As Object, e As EventArgs) Handles Cancelar.Click
        If Not IsPostBack Then

            Cancelar.Enabled = False
            nombrecompleto.Enabled = False
            Contraseña.Enabled = False
            RepetirContraseña.Enabled = False
            cerrarrPerfil.Enabled = False
            CheckBox1.Enabled = False
        End If
    End Sub
End Class