<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Magicbywoolproject.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-6 col-md-offset-3">
            <h2>Create New Account</h2>
            <div class="form-horizontal">
                <div class="form-group">
                    <label for="txtName" class="control-label">Full Name</label>
                    <asp:TextBox runat="server" ID="txtName" CssClass="form-control" required="true" />
                </div>
                <div class="form-group">
                    <label for="txtEmail" class="control-label">Email</label>
                    <asp:TextBox runat="server" ID="txtEmail" CssClass="form-control" TextMode="Email" required="true" />
                </div>
                <div class="form-group">
                    <label for="txtPassword" class="control-label">Password</label>
                    <asp:TextBox runat="server" ID="txtPassword" CssClass="form-control" TextMode="Password" required="true" />
                </div>
                <div class="form-group">
                    <label for="txtConfirmPassword" class="control-label">Confirm Password</label>
                    <asp:TextBox runat="server" ID="txtConfirmPassword" CssClass="form-control" TextMode="Password" required="true" />
                    <asp:CompareValidator runat="server" ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword"
                        ErrorMessage="Passwords do not match!" CssClass="text-danger" Display="Dynamic" />
                </div>
                <div class="form-group">
                    <asp:Button runat="server" ID="btnRegister" Text="Register" CssClass="btn btn-brown btn-block" OnClick="btnRegister_Click" />
                </div>
                <div class="form-group text-center">
                    <asp:Label runat="server" ID="lblMessage" CssClass="text-success"></asp:Label>
                </div>
                <div class="form-group text-center">
                    <p>Already have an account? <a href="Login.aspx">Login here</a></p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
