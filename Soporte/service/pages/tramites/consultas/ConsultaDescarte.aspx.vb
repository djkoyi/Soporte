Public Class ConsultaDescarte
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        REGISTROConfir.Text = Session("valor")
        Session("NumeroImpresionAct") = 0
    End Sub
    Protected Sub Paginado_PreRender(sender As Object, e As EventArgs) Handles Paginado.PreRender, ListView_Clientes.PreRender
        Try
            Paginado.PageSize = 10
            ListView_Clientes.DataBind()
        Catch ex As Exception

        End Try

    End Sub
    Protected Sub btnSelCliente_Click(sender As Object, e As EventArgs) Handles btnSelCliente.Click
        Try

            Session("NumeroImpresionAct") = txtCliente.Text
            If txtCliente.Text <> "" Then
                Session("NumeroImpresionAct") = txtCliente.Text
                Session("txtBusqueda") = txtCliente.Text
                Dim Param As Parameter = New Parameter 'SqlParameter
                SqlDataSource1.SelectParameters.Clear()
                Param.Name = "numero"
                Param.Direction = ParameterDirection.Input
                Param.DefaultValue = txtCliente.Text
                Param.Type = TypeCode.String
                Dim strSQL As String
                strSQL = "sp_Consulta_descarte_Buscar"
                SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.StoredProcedure
                SqlDataSource1.SelectParameters.Add(Param)
                SqlDataSource1.SelectCommand = strSQL
                SqlDataSource1.DataBind()
                ListView_Clientes.DataBind()
                'SqlDataSource1.SelectParameters.Clear()
            Else
                Session("NumeroImpresionAct") = txtCliente.Text
                SqlDataSource1.SelectParameters.Clear()
                Dim strSQL1 As String
                strSQL1 = "sp_Consulta_descartes_Imprimir"
                SqlDataSource1.SelectCommandType = SqlDataSourceCommandType.StoredProcedure
                SqlDataSource1.SelectCommand = strSQL1
                SqlDataSource1.DataBind()
                ListView_Clientes.DataBind()
            End If

        Catch ex As Exception

        End Try

    End Sub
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