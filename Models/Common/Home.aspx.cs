using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace DDFootWear.Models.Common
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindFeaturedProducts();
            }
        }

        private void BindFeaturedProducts()
        {
            var products = new List<ProductViewModel>
            {
                new ProductViewModel
                {
                    Id = 1,
                    Title = "Running Sneakers",
                    Price = 7499,
                    OldPrice = 8999,
                    ShortDescription = "Lightweight running shoes for everyday performance.",
                    Rating = 4.5,
                    Reviews = 120,
                    Badge = "Best Seller",
                    CategoryCss = "running"
                },
                new ProductViewModel
                {
                    Id = 2,
                    Title = "Classic Formal Shoes",
                    Price = 10999,
                    OldPrice = null,
                    ShortDescription = "Elegant formal footwear for business and events.",
                    Rating = 4.0,
                    Reviews = 85,
                    Badge = "New",
                    CategoryCss = "formal"
                },
                new ProductViewModel
                {
                    Id = 3,
                    Title = "Casual Comfort",
                    Price = 5299,
                    OldPrice = 5999,
                    ShortDescription = "Everyday casual shoes with superior comfort.",
                    Rating = 4.7,
                    Reviews = 200,
                    Badge = "Limited",
                    CategoryCss = "casual"
                }
            };

            RptProducts.DataSource = products;
            RptProducts.DataBind();
        }

        protected void BtnSubscribe_Click(object sender, EventArgs e)
        {
            var email = txtEmail.Text.Trim();
            if (string.IsNullOrEmpty(email) || !email.Contains("@"))
            {
                lblSubscribeMsg.Text = "Please enter a valid email address.";
                return;
            }

            // TODO: persist subscription
            lblSubscribeMsg.Text = "Thank you for subscribing!";
        }

        protected void RptProducts_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem)
                return;

            if (!(e.Item.DataItem is ProductViewModel product)) return;

            if (e.Item.FindControl("starsContainer") is HtmlGenericControl starsContainer)
            {
                int fullStars = (int)Math.Floor(product.Rating);
                bool halfStar = (product.Rating - fullStars) >= 0.5;

                for (int i = 0; i < fullStars; i++)
                {
                    starsContainer.InnerHtml += "<i class='fa-solid fa-star'></i>";
                }

                if (halfStar)
                {
                    starsContainer.InnerHtml += "<i class='fa-solid fa-star-half-stroke'></i>";
                }
            }
        }

        protected void RptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                _ = e.CommandArgument.ToString();
                // TODO: add to cart logic
            }
        }
    }

    public class ProductViewModel
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public int Price { get; set; }
        public int? OldPrice { get; set; }
        public string ShortDescription { get; set; }
        public double Rating { get; set; }
        public int Reviews { get; set; }
        public string Badge { get; set; }
        public string CategoryCss { get; set; }
    }
}
