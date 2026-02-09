<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Magicbywoolproject.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>About Crochet Store</h1>
    
    <div class="about-content">
        <div class="row">
            <div class="col-md-6">
                <h3>Our Story</h3>
                <p>
                    Crochet Store was founded in 2015 by Sarah Johnson, a passionate crochet artist who wanted to share her handmade creations with the world. 
                    What started as a small Etsy shop has grown into a thriving community of crafters and crochet lovers.
                </p>
                <p>
                    We believe in the beauty of handmade items and the personal touch that comes with each stitch. 
                    Every product in our store is made with care, attention to detail, and a lot of love.
                </p>
            </div>
            <div class="col-md-6">
                <h3>Our Mission</h3>
                <p>
                    Our mission is to provide high-quality, handmade crochet products while supporting independent artisans. 
                    We work directly with skilled crocheters to bring you unique, beautiful items that can't be found in regular stores.
                </p>
                <p>
                    We're committed to sustainable practices and use eco-friendly materials whenever possible. 
                    Each purchase supports the artisans who create these wonderful pieces.
                </p>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-12">
                <h3>Why Choose Us?</h3>
                <div class="row">
                    <div class="col-md-3 text-center">
                        <div class="feature-icon">
                            <i class="fa fa-heart"></i>
                        </div>
                        <h4>Handmade with Love</h4>
                        <p>Each item is individually crafted</p>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="feature-icon">
                            <i class="fa fa-leaf"></i>
                        </div>
                        <h4>Eco-Friendly</h4>
                        <p>Using sustainable materials</p>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="feature-icon">
                            <i class="fa fa-star"></i>
                        </div>
                        <h4>Premium Quality</h4>
                        <p>Only the best materials used</p>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="feature-icon">
                            <i class="fa fa-truck"></i>
                        </div>
                        <h4>Free Shipping</h4>
                        <p>On orders over $50</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
