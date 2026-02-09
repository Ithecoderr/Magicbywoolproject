using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Magicbywoolproject
{
        public partial class ProductDetails : Page
        {
            private List<Product> products = new List<Product>
        {
            new Product { Id = 1, Name = "Amigurumi Bunny", Price = 24.99m,
                ShortDescription = "Adorable handmade bunny toy",
                FullDescription = "This cute amigurumi bunny is made with soft cotton yarn and filled with hypoallergenic stuffing. Perfect for children and collectors. Each bunny is approximately 8 inches tall and comes with a small heart stitched on its chest.",
                ImageUrl = "Products/amigurumi.jpg", Category = "Toys" },
            new Product { Id = 2, Name = "Cozy Blanket", Price = 89.99m,
                ShortDescription = "Warm and comfortable blanket",
                FullDescription = "Large crochet blanket made with premium wool blend. Perfect for cold nights and adds cozy charm to any room. Measures 60x80 inches. Machine washable on gentle cycle.",
                ImageUrl = "Products/blanket.jpg", Category = "Home" },
            new Product { Id = 3, Name = "Winter Hat", Price = 29.99m,
                ShortDescription = "Warm winter beanie",
                FullDescription = "Handmade winter hat with pom-pom. Made with acrylic yarn for warmth and durability. Available in multiple colors. One size fits most adults.",
                ImageUrl = "Products/hat.jpg", Category = "Accessories" },
            new Product { Id = 4, Name = "Infinity Scarf", Price = 34.99m,
                ShortDescription = "Elegant loop scarf",
                FullDescription = "Beautiful infinity scarf made with soft wool. One continuous loop that can be worn in multiple styles. Measures 60 inches in circumference. Perfect for all seasons.",
                ImageUrl = "Products/scarf.jpg", Category = "Accessories" },
            new Product { Id = 5, Name = "Baby Booties", Price = 19.99m,
                ShortDescription = "Soft baby shoes",
                FullDescription = "Adorable crochet baby booties with ribbon ties. Made with baby-safe cotton yarn. Suitable for 0-6 months. Hand wash only.",
                ImageUrl = "Products/booties.jpg", Category = "Baby" },
            new Product { Id = 6, Name = "Market Bag", Price = 39.99m,
                ShortDescription = "Eco-friendly shopping bag",
                FullDescription = "Sturdy crochet market bag made with cotton rope. Expandable and perfect for groceries. Can hold up to 20 lbs. Eco-friendly alternative to plastic bags.",
                ImageUrl = "Products/bag.jpg", Category = "Home" }
        };

            protected void Page_Load(object sender, EventArgs e)
            {
                if (!IsPostBack)
                {
                    LoadProduct();
                }
            }

            private void LoadProduct()
            {
                string idParam = Request.QueryString["id"];
                if (int.TryParse(idParam, out int productId))
                {
                    Product product = products.Find(p => p.Id == productId);
                    if (product != null)
                    {
                        litProductName.Text = product.Name;
                        litPrice.Text = product.Price.ToString("0.00");
                        litCategory.Text = product.Category;
                        litDescription.Text = product.FullDescription;
                        imgProduct.ImageUrl = product.ImageUrl;
                    }
                    else
                    {
                        Response.Redirect("Shop.aspx");
                    }
                }
                else
                {
                    Response.Redirect("Shop.aspx");
                }
            }

            protected void btnAddToCart_Click(object sender, EventArgs e)
            {
                // In a real application, this would add to a shopping cart
                // For now, just show a message
                ScriptManager.RegisterStartupScript(this, GetType(), "AddToCart",
                    "alert('Product added to cart!');", true);
            }
        }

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
    
}
