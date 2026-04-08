<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Library.Register" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <title>Qeydiyyat</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Qeydiyyat</h2>

        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" /><br />

        <label>İstifadəçi adı:</label><br />
        <asp:TextBox ID="txtUsername" runat="server" /><br /><br />

        <label>Şifrə:</label><br />
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /><br /><br />

        <label>Email:</label><br />
        <asp:TextBox ID="txtEmail" runat="server" /><br /><br />

        <asp:Button ID="btnRegister" runat="server" Text="Qeydiyyat" OnClick="btnRegister_Click" />
        <br /><br />
        <a href="Login.aspx">Artıq hesabınız var? Daxil olun</a>
    </form>
</body>
</html>