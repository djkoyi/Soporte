Public Class ConsultaActivos
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
        Dim TblDet As DataTable
        Dim Tbl As DataTable
        Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
            'switch para mostrar/quitar mensajes informativos...
            If Session("Info") = "true" Then
                Session("Info") = "false"
                lblInfo.Text = ""
            End If
            Validacion()
        End Sub
        Protected Sub Paginado_PreRender(sender As Object, e As EventArgs) Handles Paginado.PreRender, ListView_Clientes.PreRender
            Paginado.PageSize = 10
            ListView_Clientes.DataBind()
        End Sub
        Sub ListView_Clientes_ItemCanceling(sender As Object, e As ListViewCancelEventArgs)
            Dim strSQL As String
            strSQL = "SELECT * FROM [equipo] WHERE activo like '%" & txtCliente.Text & "%' ORDER BY [activo];"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.Text
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()
        End Sub
        Sub ListView_Clientes_ItemEditing(sender As Object, e As ListViewEditEventArgs)
            Dim strSQL As String
            strSQL = "SELECT * FROM [equipo] WHERE activo like '%" & txtCliente.Text & "%' ORDER BY [activo];"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.Text
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()
        End Sub
        Sub ListView_Clientes_ItemInserted(sender As Object, e As ListViewInsertedEventArgs)
            If e.Exception IsNot Nothing Then
                If e.AffectedRows = 0 Then
                    e.KeepInInsertMode = True
                    lblInfo.CssClass = "label label-danger"
                    lblInfo.Text = " ¡Error en la grabación. Verifique los valores e inténtelo de nuevo! "
                    Session("info") = True
                Else
                    lblInfo.CssClass = "label label-danger"
                    lblInfo.Text = "¡Error en la grabación. Verifique los valores del nuevo contacto e inténtelo de nuevo! "
                    Session("info") = True
                End If
                e.ExceptionHandled = True
            Else
            lblInfo.Text = " ¡Activo creado OK! "
            lblInfo.CssClass = "label label-success"
                Session("info") = True
            End If
        End Sub
        Sub ListView_Clientes_ItemDeleted(sender As Object, e As ListViewDeletedEventArgs)
            If e.Exception Is Nothing Then
                If e.AffectedRows > 0 Then
                    lblInfo.Text = " ¡El cliente ha sido eliminado OK! "
                    lblInfo.CssClass = "label label-success"
                    Session("info") = True
                Else
                    lblInfo.Text = " ¡No se ha eliminado ningún cliente! "
                    lblInfo.CssClass = "label label-danger"
                    Session("info") = True
                End If
            Else
                e.ExceptionHandled = True
                lblInfo.CssClass = "label label-danger"
                lblInfo.Text = " ¡Se ha producido un error al intentar eliminar el cliente! "
                Session("info") = True
            End If
        End Sub
        Sub ListView_Clientes_ItemUpdated(sender As Object, e As ListViewUpdatedEventArgs)
            Dim strSQL As String
            strSQL = "SELECT * FROM [equipo] WHERE activo like '%" & txtCliente.Text & "%' ORDER BY [activo];"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.Text
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()
        If e.Exception IsNot Nothing Then
            If e.AffectedRows = 0 Then
                e.KeepInEditMode = True
                lblInfo.CssClass = "label label-danger"
                lblInfo.Text = " ¡Error en la actualización. Verifique valores e inténtelo de nuevo! "
                Session("info") = True
            Else
                lblInfo.CssClass = "label label-danger"
                lblInfo.Text = " ¡Error en la actualización. Verifique valores e inténtelo de nuevo! "
                Session("info") = True
            End If
            e.ExceptionHandled = True
            Exit Sub
        End If
        lblInfo.Text = " ¡Activo modificado OK! "
        lblInfo.CssClass = "label label-success"
            Session("info") = True
        End Sub
    Protected Sub btnSelCliente_Click(sender As Object, e As EventArgs) Handles btnSelCliente.Click
        If txtCliente.Text <> "" Then
            lblInfo.Text = ""
            Session("txtBusqueda") = txtCliente.Text
            Dim strSQL As String
            strSQL = "SELECT a.[activo]
      ,a.[descripcion]
      ,a.[marca]
      ,a.[modelo]
      ,a.[serie]
      ,a.[estado]
      ,a.[fecha_instalacion]
      ,a.[fecha_adquisicion]
      ,a.provincia
      ,c.ue as unidadpertenece
      ,d.departamento as pertenecepartamento
      ,a.pertenecepartamento
      ,a.[SistemOperativo]
      ,a.[observaciones]
      ,a.[UserID]
  FROM equipo as a
  left join Provincia as b 
		On a.Provincia = b.Provincia
		left join UnidadEjecutora as c 
	On c.ue = a.unidadpertenece
	 left join departamento as d
		On a.pertenecepartamento = d.departamento WHERE (activo like '%" & RTrim(txtCliente.Text) & "%' OR a.provincia like '%" & RTrim(txtCliente.Text) & "%' OR c.ue like '%" & RTrim(txtCliente.Text) & "%' OR departamento like '%" & RTrim(txtCliente.Text) & "%' OR serie like '%" & RTrim(txtCliente.Text) & "%' OR modelo like '%" & RTrim(txtCliente.Text) & "%' OR descripcion like '%" & RTrim(txtCliente.Text) & "%' OR marca like '%" & RTrim(txtCliente.Text) & "%') ORDER BY [activo];"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.Text
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()

        End If
    End Sub
    Protected Sub btnSelCliente1_Click(sender As Object, e As EventArgs) Handles btnSelCliente1.Click
        If txtCliente2.Text <> "" Then
            lblInfo.Text = ""
            Session("txtBusqueda") = txtCliente2.Text
            Dim strSQL As String
            strSQL = "
SELECT a.[activo]
      ,a.[descripcion]
      ,a.[marca]
      ,a.[modelo]
      ,a.[serie]
      ,a.[estado]
      ,a.[fecha_instalacion]
      ,a.[fecha_adquisicion]
      ,a.provincia
      ,c.ue as unidadpertenece
      ,d.departamento as pertenecepartamento
      ,a.[SistemOperativo]
      ,a.[observaciones]
      ,a.[UserID]
  FROM equipo as a
  left join Provincia as b 
		On a.Provincia = b.Provincia
		left join UnidadEjecutora as c 
	On c.ue = a.unidadpertenece
	 left join departamento as d
		On a.pertenecepartamento = d.departamento
		 where (descripcion Like '%" & RTrim(txtCliente2.Text) & "%' and c.ueId like '%" & RTrim(TbxUnidadEjec.Text) & "%' and departamentoId like  '%" & RTrim(Departamentocbx.Text) & "%' )"
            SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.Text
            SqlDataSource1.SelectCommand = strSQL
            SqlDataSource1.DataBind()
            ListView_Clientes.DataBind()
        End If
    End Sub

    Private Sub Validacion()
            Try
                Dim Rango As String
                Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
                Rango = Tbl.Rows(0).Item("privilegios").ToString
                If Rango = "Administrador" Then
                Else
                    Dim vlLabel As Button
                    'Llamamos a la funcion y le pasamos los parametros
                    Dim vlLabelPrueba As Control = BuscarControl(Me.Page, ListView_Clientes, "UpdateButton")
                    'Si el resultado es diferente de nulo
                    If vlLabelPrueba IsNot Nothing Then
                        'El label que utilizaremos es igual al label que mandamos a buscar
                        vlLabel = CType(vlLabelPrueba, Button)
                        'Modificamos el texto
                        vlLabel.Enabled = False
                    End If
                    'EditButton.enabled = False
                End If
            Catch ex As Exception
            End Try
        End Sub

        '/// <summary>
        '/// Funcion para buscar controles dentro de otro
        '/// </summary>
        '/// <param name="pForm">Formulario o pagina</param>
        '/// <param name="pControlPadre">Control Padre</param>
        '/// <param name="pControlNombre">Control a Buscar</param>
        '/// <returns></returns>
        Private Shared Function BuscarControl(ByVal pForm As Control, ByVal pControlPadre As Control, ByVal pControlNombre As String) As Control
            If pControlPadre.ID = pControlNombre Then
                'Retornamos el control si es igual al control padre
                Return pControlPadre
            End If

            'Recorremos los controles que hayan dentro del control padre
            For Each subControl As Control In pControlPadre.Controls
                Dim resultado As Control = BuscarControl(pForm, subControl, pControlNombre)
                If resultado IsNot Nothing Then
                    'Retornamos el control que estamos buscando
                    Return resultado
                End If
            Next subControl

            'Sino lo encuentra retornamos nulo
            Return Nothing
        End Function


End Class
