<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Books.aspx.cs" Inherits="Library.Books" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <title>Kitablar</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Kitabxana</h2>

        <asp:Label ID="lblWelcome" runat="server" />&nbsp;&nbsp;
        <asp:Button ID="btnLogout" runat="server" Text="Çıxış" OnClick="btnLogout_Click" />

        <hr />

        <%-- Mesaj --%>
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" /><br />

        <%-- Yeni kitab əlavə et --%>
        <h3>Yeni Kitab Əlavə Et</h3>
        <label>Ad:</label><br />
        <asp:TextBox ID="txtTitle" runat="server" /><br /><br />

        <label>Müəllif:</label><br />
        <asp:TextBox ID="txtAuthor" runat="server" /><br /><br />

        <label>İl:</label><br />
        <asp:TextBox ID="txtYear" runat="server" /><br /><br />

        <label>Janr:</label><br />
        <asp:TextBox ID="txtGenre" runat="server" /><br /><br />

        <asp:Button ID="btnAdd" runat="server" Text="Əlavə et" OnClick="btnAdd_Click" />

        <hr />

        <%-- Kitablar siyahısı --%>
        <h3>Kitablar</h3>
        <asp:GridView ID="gvBooks" runat="server" AutoGenerateColumns="False"
            DataKeyNames="Id"
            OnRowEditing="gvBooks_RowEditing"
            OnRowUpdating="gvBooks_RowUpdating"
            OnRowCancelingEdit="gvBooks_RowCancelingEdit"
            OnRowDeleting="gvBooks_RowDeleting">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                <asp:TemplateField HeaderText="Ad">
                    <ItemTemplate><asp:Label runat="server" Text='<%# Eval("Title") %>'/></ItemTemplate>
                    <EditItemTemplate><asp:TextBox ID="txtEditTitle" runat="server" Text='<%# Eval("Title") %>'/></EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Müəllif">
                    <ItemTemplate><asp:Label runat="server" Text='<%# Eval("Author") %>'/></ItemTemplate>
                    <EditItemTemplate><asp:TextBox ID="txtEditAuthor" runat="server" Text='<%# Eval("Author") %>'/></EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="İl">
                    <ItemTemplate><asp:Label runat="server" Text='<%# Eval("Year") %>'/></ItemTemplate>
                    <EditItemTemplate><asp:TextBox ID="txtEditYear" runat="server" Text='<%# Eval("Year") %>'/></EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Janr">
                    <ItemTemplate><asp:Label runat="server" Text='<%# Eval("Genre") %>'/></ItemTemplate>
                    <EditItemTemplate><asp:TextBox ID="txtEditGenre" runat="server" Text='<%# Eval("Genre") %>'/></EditItemTemplate>
                </asp:TemplateField>
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True"
                    EditText="Dəyiş" DeleteText="Sil" UpdateText="Yadda saxla" CancelText="Ləğv et"/>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>