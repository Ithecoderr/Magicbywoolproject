using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Magicbywoolproject
{
    public partial class Shop : System.Web.UI.Page
    {
            public class Product
            {
                public int Id { get; set; }
                public string Name { get; set; }
                public decimal Price { get; set; }
                public string ShortDescription { get; set; }
                public string FullDescription { get; set; }
                public string ImageUrl { get; set; }
                public string Category { get; set; }
            }

            private List<Product> products = new List<Product>
            {
            new Product { Id = 1, Name = "Amigurumi Bunny", Price = 24.99m,
                ShortDescription = "Adorable handmade bunny toy",
                FullDescription = "This cute amigurumi bunny is made with soft cotton yarn and filled with hypoallergenic stuffing. Perfect for children and collectors.",
                ImageUrl = "Products/amigurumi.jpg", Category = "Toys" },
            new Product { Id = 2, Name = "Cozy Blanket", Price = 89.99m,
                ShortDescription = "Warm and comfortable blanket",
                FullDescription = "Large crochet blanket made with premium wool blend. Perfect for cold nights and adds cozy charm to any room.",
                ImageUrl = "Products/blanket.jpg", Category = "Home" },
            new Product { Id = 3, Name = "Winter Hat", Price = 29.99m,
                ShortDescription = "Warm winter beanie",
                FullDescription = "Handmade winter hat with pom-pom. Made with acrylic yarn for warmth and durability.",
                ImageUrl = "Products/hat.jpg", Category = "Accessories" },
            new Product { Id = 4, Name = "Infinity Scarf", Price = 34.99m,
                ShortDescription = "Elegant loop scarf",
                FullDescription = "Beautiful infinity scarf made with soft wool. One continuous loop that can be worn in multiple styles.",
                ImageUrl = "Products/scarf.jpg", Category = "Accessories" },
            new Product { Id = 5, Name = "Baby Booties", Price = 19.99m,
                ShortDescription = "Soft baby shoes",
                FullDescription = "Adorable crochet baby booties with ribbon ties. Made with baby-safe cotton yarn.",
                ImageUrl = "Products/booties.jpg", Category = "Baby" },
            new Product { Id = 6, Name = "Market Bag", Price = 39.99m,
                ShortDescription = "Eco-friendly shopping bag",
                FullDescription = "Sturdy crochet market bag made with cotton rope. Expandable and perfect for groceries.",
                ImageUrl = "Products/bag.jpg", Category = "Home" }
            };

            protected void Page_Load(object sender, EventArgs e)
            {
                if (!IsPostBack)
                {
                    BindProducts();
                }
            }

            private void BindProducts()
            {
                string searchTerm = Request.QueryString["search"];
                List<Product> filteredProducts = products;

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    filteredProducts = products.FindAll(p =>
                        p.Name.ToLower().Contains(searchTerm.ToLower()) ||
                        p.ShortDescription.ToLower().Contains(searchTerm.ToLower()) ||
                        p.Category.ToLower().Contains(searchTerm.ToLower()));

                    lblSearchResults.Text = $"Showing results for '{searchTerm}'";
                }

                rptProducts.DataSource = filteredProducts;
                rptProducts.DataBind();
            }
    }
}
