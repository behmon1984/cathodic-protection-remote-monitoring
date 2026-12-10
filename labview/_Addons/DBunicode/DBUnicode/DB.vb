Imports System.Data.Odbc
Public Class DB

    Public Function ReadText(ConnectionString As String, Query As String, ColumnName As String) As String
        Dim Value As String = String.Empty
        Using con As New OdbcConnection(ConnectionString)
            Using cmd As New OdbcCommand(Query, con)
                con.Open()
                Dim da As New OdbcDataAdapter(cmd)
                Dim ds As New DataSet
                da.Fill(ds, "tbl")
                con.Close()
                Dim dt As DataTable = ds.Tables("tbl")
                If dt.Rows.Count > 0 Then
                    Value = dt(0)(ColumnName)
                End If
            End Using
        End Using

        Return Value
    End Function

End Class
