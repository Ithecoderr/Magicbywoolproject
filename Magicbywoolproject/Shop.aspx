<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="Magicbywoolproject.Shop" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Our Products</h1>
    
    <div class="row">
        <div class="col-md-12">
            <asp:Label runat="server" ID="lblSearchResults" CssClass="search-results"></asp:Label>
        </div>
    </div>
    
    <div class="row product-list">
        <asp:Repeater ID="rptProducts" runat="server">
            <ItemTemplate>
                <div class="col-md-4">
                    <div class="product-card">
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Name") %>' class="product-image" />
                        <h3><%# Eval("Name") %></h3>
                        <p class="price">$<%# Eval("Price") %></p>
                        <p class="description"><%# Eval("ShortDescription") %></p>
                        <a href='Product.aspx?id=<%# Eval("Id") %>' class="btn btn-brown">View Details</a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
