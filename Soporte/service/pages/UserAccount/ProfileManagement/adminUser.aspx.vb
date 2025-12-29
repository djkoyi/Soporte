Public Class adminUser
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

            Else
                Response.Redirect("/error.aspx", True)
            End If
        Catch ex As Exception

        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then
            Menu1.Items(0).Selected = True
            Validacion()
            Panel1.Visible = False
            ALERTAS_DESACTIVADOS()
            'Cuadro.Visible = False

        End If
        If Session("Info") = "true" Then
            Session("Info") = "false"
            lblInfo.Text = ""
        End If
    End Sub
    Private Function GenerarCadena(ByVal numeroCaracteres As Integer) As String
        ' Dimensionamos un array para almacenar tanto las
        ' letras mayúsculas como minúsculas (52 letras).
        '
        Dim letras(51) As String
        ' Rellenamos el array.
        '
        Dim n As Integer
        For item As Int32 = 65 To 90
            letras(n) = Chr(item)
            letras(n + 1) = letras(n).ToLower
            n += 2
        Next
        Dim cadenaAleatoria As String = String.Empty
        ' Iniciamos el generador de números aleatorios
        '
        Dim rnd As New Random(DateTime.Now.Millisecond)
        For n = 0 To numeroCaracteres
            Dim numero As Integer = rnd.Next(0, 51)
            cadenaAleatoria &= letras(numero)
        Next
        Return cadenaAleatoria
    End Function
    Protected Sub Menu1_MenuItemClick(ByVal sender As Object, ByVal e As MenuEventArgs) Handles Menu1.MenuItemClick
        Validacion()
        MultiView1.ActiveViewIndex = Int32.Parse(e.Item.Value)
        Select Case e.Item.Value
            Case 0
            Case 1
            Case 2
        End Select
    End Sub
    Protected Sub Menu2_MenuItemClick(sender As Object, e As MenuEventArgs) Handles Menu2.MenuItemClick
        Validacion()
        MultiView2.ActiveViewIndex = Int32.Parse(e.Item.Value)
        Select Case e.Item.Value
            Case 3
            Case 4
        End Select
    End Sub
    Protected Sub Menu3_MenuItemClick(sender As Object, e As MenuEventArgs) Handles Menu3.MenuItemClick
        Validacion()
        MultiView3.ActiveViewIndex = Int32.Parse(e.Item.Value)
        Select Case e.Item.Value
            Case 3
            Case 4
        End Select
    End Sub
#Region "DATOS DE USUARIOS"

    Public Sub MostrarUnidadEjecutora()
        Try
            Me.TbxUnidadEjec.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_Provincia_Unidad", provincia.Text).Tables(0)
            Me.TbxUnidadEjec.DataTextField = "UnidadEjecutora"
            Me.TbxUnidadEjec.DataValueField = "UnidadEjecutora"
            Me.TbxUnidadEjec.DataBind()
        Catch ex As Exception
        End Try
    End Sub
    'DATOS DOBLE



#Region "PANEL DE DATOS"
    Protected Sub BuscarUserList_Click(sender As Object, e As EventArgs) Handles BuscarUserList.Click
        Try
            TblDet = objQuery.MostraDatos("sp_Consulta_usuario_datos", Me.ConsultarDatosText.Text).Tables(0)
            provinciaMenu.SelectedValue = TblDet.Rows(0).Item("provincia").ToString
            UnidadEjecMENU.SelectedValue = TblDet.Rows(0).Item("unidadejecutora").ToString
            DatosCompletos.Text = TblDet.Rows(0).Item("personal").ToString
            Privilegios2.SelectedValue = TblDet.Rows(0).Item("privilegios").ToString
        Catch ex As Exception

        End Try
    End Sub

    Protected Sub Button2_Click(sender As Object, e As EventArgs) Handles Button2.Click
        If Page.IsPostBack Then
            objQuery.AgregarDatos("SP_UPDATE_usuario_sin_privilegios_sin_pass", ConsultarDatosText.Text,
                                      DatosCompletos.Text,
                                      Privilegios2.Text,
                                      UnidadEjecMENU.Text,
                                      provinciaMenu.Text)
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)

            ConsultarDatosText.Text = String.Empty
            DatosCompletos.Text = String.Empty

        End If
    End Sub
#End Region
    Public Function ValUsuario()
        TblDet = objQuery.MostraDatos("sp_Consulta_usuario", Me.UserName.Text).Tables(0)
        For Each datarow In TblDet.Rows
            If datarow.item(0) >= 1 Then
                Return True
            End If
        Next
        Return False
    End Function
    Public Function ValRegistro()
        TblDet = objQuery.MostraDatos("sp_Consulta_validacion_usuario", Me.UserName.Text).Tables(0)
        For Each datarow In TblDet.Rows
            If datarow.item(1) >= 1 Then
                Return True
            End If
        Next
        Return False
    End Function

    Protected Sub ALERTAS_DESACTIVADOS()
        AlertaDIV.Visible = False
        AlertaErrorDIV.Visible = False
        AlertaCorrectoDIV.Visible = False
    End Sub
    Protected Sub provincia_SelectedIndexChanged(sender As Object, e As EventArgs) Handles provincia.SelectedIndexChanged
        MostrarUnidadEjecutora()
    End Sub
    Protected Sub btn_salir(sender As Object, e As EventArgs) Handles btnSalir.Click
        VerificacionUsuario.Visible = True
        H1ERROR.InnerText = String.Empty
        Validacion()
        ALERTAS_DESACTIVADOS()
        Button1.Visible = True
        Panel1.Visible = False
        UserName.Enabled = True
        Condicion.InnerText = String.Empty
        UserName.Text = String.Empty
    End Sub
    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        Try

            Dim validado As Boolean
            ValUsuario()
            TblDet = objQuery.MostraDatos("sp_Consulta_validacion_usuario", Me.UserName.Text).Tables(0)
            validado = (TblDet.Rows(0).Item("Estado"))
            If validado = True Then
                VerificacionUsuario.Visible = False
                Panel1.Visible = False
                H1ERROR.InnerText = "El usuario " + UserName.Text + " Ya fue validado"
            Else
                If ValUsuario() = True Then
                    Condicion.InnerText = "Usuario Existente"
                    Panel1.Visible = False
                    UserName.Enabled = True
                Else
                    Condicion.InnerText = "Usuario  Inexistente"
                    Panel1.Visible = True
                    UserName.Enabled = False
                    Button1.Visible = False

                End If
            End If

        Catch ex As Exception
            Condicion.InnerText = "EL usuario No tiene perfil de acceso!"
            TblDet.Rows.Clear()
        End Try
    End Sub
    Protected Sub LoginButton_Click(sender As Object, e As EventArgs) Handles LoginButton.Click
        'Dim chequeo As CheckBox
        'chequeo.Checked = False
        If Page.IsPostBack Then
            objQuery.AgregarDatos("SP_GUARDAR_Usuario", UserName.Text,
                                    Funciones.SHA1(GenerarCadena(8)),
                                      NombreCompleto.Text,
                                      Privilegios.Text,
                                      TbxUnidadEjec.Text,
                                      provincia.Text)
            'objQuery.AgregarDatos("[SP_GUARDAR_VALIDACION_USUARIOS]", UserName.Text, chequeo.Checked = False)
            AlertaCorrectoDIV.Visible = True
            AlertaAFcorrecto.InnerText = "¡Creado Correctamente!"
            VerificacionUsuario.Visible = False
            Panel1.Visible = False
            AlertaDIV.Visible = False
        End If
    End Sub
    Protected Sub alertcloset_Click(sender As Object, e As EventArgs) Handles alertCloset.ServerClick
        AlertaDIV.Visible = False
    End Sub
    Protected Sub CorrectoCloset_Click(sender As Object, e As EventArgs) Handles CorrectoCloset.ServerClick
        AlertaCorrectoDIV.Visible = False
    End Sub
    Protected Sub ErrorCloset_Click(sender As Object, e As EventArgs) Handles ErrorCloset.ServerClick
        AlertaErrorDIV.Visible = False
    End Sub

#End Region
#Region "CONSULTA DE USUARIO"
    Protected Sub btnSelCliente_Click(sender As Object, e As EventArgs) Handles btnSelCliente.Click
        If txtCliente.Text <> "" Then
            lblInfo.Text = ""
            Session("txtBusqueda") = txtCliente.Text

            Dim Param As Parameter = New Parameter 'SqlParameter
            SqlDataSource1.SelectParameters.Clear()
            Param.Name = "usuario"
            Param.Direction = ParameterDirection.Input
            Param.DefaultValue = txtCliente.Text
            Param.Type = TypeCode.String
            Dim strSQL As String
            strSQL = "sp_Consulta_usuario_datos_con_validacion_consulta"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.StoredProcedure
            SqlDataSource1.SelectParameters.Add(Param)
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()
            'SqlDataSource1.SelectParameters.Clear()
        Else
        End If
    End Sub
    Protected Sub Paginado_PreRender(sender As Object, e As EventArgs) Handles Paginado.PreRender
        Try
            Paginado.PageSize = 10
            ListView_Clientes.DataBind()
        Catch ex As Exception
        End Try
    End Sub


#End Region
#Region "VALIDACION"
    Protected Sub btnNuevo_Click(sender As Object, e As EventArgs) Handles btnNuevo.Click

        txtbUSer.Enabled = True
        btnGuardar.Enabled = True
    End Sub
    Protected Sub btnCancelarUsu_Click(sender As Object, e As EventArgs) Handles btnCancelarUsu.Click
        btnGuardar.Enabled = False
        txtbUSer.Text = String.Empty
        txtbUSer.Enabled = False
    End Sub

    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs) Handles btnGuardar.Click
        'If Page.IsPostBack Then
        If Page.IsPostBack Then
            objQuery.AgregarDatos("SP_GUARDAR_VALIDACION_USUARIOS", txtbUSer.Text, CheckBox1.Checked)
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
            btnGuardar.Enabled = False
            txtbUSer.Text = String.Empty
            txtbUSer.Enabled = False
        End If
        'End If
    End Sub

    Protected Sub BtnRestablecerUser_Click(sender As Object, e As EventArgs) Handles BtnRestablecerUser.Click
        If Page.IsPostBack Then
            objQuery.AgregarDatos("SP_UPDATE_VALIDACION_USUARIOS", TXTUSERREST.Text, CheckBox2.Checked)
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Restablecido Correctamente! " & "');", True)
            btnGuardar.Enabled = False
            TXTUSERREST.Text = String.Empty

        End If
    End Sub

#End Region
End Class