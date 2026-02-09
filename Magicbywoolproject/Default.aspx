<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="CrochetStore._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="jumbotron">
        <h1>Welcome to Crochet Store</h1>
        <p class="lead">Discover beautiful handmade crochet products crafted with love and care.</p>
        <p><a href="Shop.aspx" class="btn btn-primary btn-lg">Shop Now &raquo;</a></p>
    </div>

    <div class="row">
        <div class="col-md-4">
            <h2>Handmade with Love</h2>
            <p>
                Each product is carefully crafted by skilled artisans who put their heart into every stitch.
            </p>
        </div>
        <div class="col-md-4">
            <h2>Premium Quality</h2>
            <p>
                We use only the finest yarns and materials to ensure durability and comfort.
            </p>
        </div>
        <div class="col-md-4">
            <h2>Unique Designs</h2>
            <p>
                Find one-of-a-kind pieces that you won't see anywhere else.
            </p>
        </div>
    </div>

    <div class="row featured-products">
        <h2 class="text-center">Featured Products</h2>
        <div class="col-md-3">
            <div class="product-card">
                <img src="Products/amigurumi.jpg" alt="Amigurumi Bunny" class="product-image" />
                <h3>Amigurumi Bunny</h3>
                <p>$24.99</p>
                <a href="Product.aspx?id=1" class="btn btn-brown">View Details</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="product-card">
                <img src="Products/blanket.jpg" alt="Crochet Blanket" class="product-image" />
                <h3>Cozy Blanket</h3>
                <p>$89.99</p>
                <a href="Product.aspx?id=2" class="btn btn-brown">View Details</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="product-card">
                <img src="Products/hat.jpg" alt="Winter Hat" class="product-image" />
                <h3>Winter Hat</h3>
                <p>$29.99</p>
                <a href="Product.aspx?id=3" class="btn btn-brown">View Details</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="product-card">
                <img src="Products/scarf.jpg" alt="Infinity Scarf" class="product-image" />
                <h3>Infinity Scarf</h3>
                <p>$34.99</p>
                <a href="Product.aspx?id=4" class="btn btn-brown">View Details</a>
            </div>
        </div>
    </div>
</asp:Content>