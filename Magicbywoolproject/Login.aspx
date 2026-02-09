<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Magicbywoolproject.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-4 col-md-offset-4">
            <h2>Login</h2>
            <div class="form-horizontal">
                <div class="form-group">
                    <label for="txtEmail" class="control-label">Email</label>
                    <asp:TextBox runat="server" ID="txtEmail" CssClass="form-control" TextMode="Email" required="true" />
                </div>
                <div class="form-group">
                    <label for="txtPassword" class="control-label">Password</label>
                    <asp:TextBox runat="server" ID="txtPassword" CssClass="form-control" TextMode="Password" required="true" />
                </div>
                <div class="form-group">
                    <asp:CheckBox runat="server" ID="chkRemember" Text=" Remember me" />
                </div>
                <div class="form-group">
                    <asp:Button runat="server" ID="btnLogin" Text="Login" CssClass="btn btn-brown btn-block" OnClick="btnLogin_Click" />
                </div>
                <div class="form-group text-center">
                    <asp:Label runat="server" ID="lblMessage" CssClass="text-danger"></asp:Label>
                </div>
                <div class="form-group text-center">
                    <p>Don't have an account? <a href="Register.aspx">Register here</a></p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>