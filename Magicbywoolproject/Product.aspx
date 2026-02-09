<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="Magicbywoolproject.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row product-detail">
        <div class="col-md-6">
            <asp:Image runat="server" ID="imgProduct" CssClass="product-detail-image" />
        </div>
        <div class="col-md-6">
            <h1><asp:Literal runat="server" ID="litProductName"></asp:Literal></h1>
            <p class="price">$<asp:Literal runat="server" ID="litPrice"></asp:Literal></p>
            <p class="category">Category: <asp:Literal runat="server" ID="litCategory"></asp:Literal></p>
            <div class="product-description">
                <asp:Literal runat="server" ID="litDescription"></asp:Literal>
            </div>
            <div class="product-actions">
                <div class="form-group">
                    <label for="ddlQuantity">Quantity:</label>
                    <asp:DropDownList runat="server" ID="ddlQuantity" CssClass="form-control">
                        <asp:ListItem Text="1" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="2" Value="2"></asp:ListItem>
                        <asp:ListItem Text="3" Value="3"></asp:ListItem>
                        <asp:ListItem Text="4" Value="4"></asp:ListItem>
                        <asp:ListItem Text="5" Value="5"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <asp:Button runat="server" ID="btnAddToCart" Text="Add to Cart" CssClass="btn btn-brown btn-lg" OnClick="btnAddToCart_Click" />
                <a href="Shop.aspx" class="btn btn-default btn-lg">Continue Shopping</a>
            </div>
        </div>
    </div>
</asp:Content>