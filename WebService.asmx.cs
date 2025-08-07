using System;
using System.Web;
using System.Web.Services;
using System.Web.Services.Protocols;
using System.Data;
using System.Data.SqlClient;
using Business_Layer; // Reference to your business layer namespace

namespace DDFootWear
{
    /// <summary>
    /// Summary description for WebService
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class WebService : System.Web.Services.WebService
    {
        // Instantiate your business layer services
        private readonly DDFootWearUserService _userService = new DDFootWearUserService();
        private readonly ProductService _productService = new ProductService();
        private readonly OrderService _orderService = new OrderService();
        private readonly StockService _stockService = new StockService();
        private readonly AdminService _adminService = new AdminService();

        // ----------------------------------------------------------------------
        // User Service Methods
        // ----------------------------------------------------------------------

        [WebMethod]
        public bool Login(string username, string password)
        {
            return _userService.Login(username, password);
        }

        [WebMethod]
        public bool AuthenticatePartner(string email, string password)
        {
            return _userService.AuthenticatePartner(email, password);
        }

        [WebMethod]
        public bool RegisterPartner(string companyName, string email, string phone, string username, string password)
        {
            return _userService.RegisterPartner(companyName, email, phone, username, password);
        }

        [WebMethod]
        public DataTable GetAllPartners()
        {
            return _userService.GetAllPartners();
        }

        [WebMethod]
        public bool DeletePartner(int partnerId)
        {
            return _userService.DeletePartner(partnerId);
        }

        [WebMethod]
        public bool UpdatePartner(int partnerId, string companyName, string email, string phone, string username)
        {
            return _userService.UpdatePartner(partnerId, companyName, email, phone, username);
        }

        [WebMethod]
        public bool RegisterOutlet(string outletName, string email, string password, string address, string phone)
        {
            return _userService.RegisterOutlet(outletName, email, password, address, phone);
        }

        [WebMethod]
        public bool AuthenticateOutlet(string email, string password)
        {
            return _userService.AuthenticateOutlet(email, password);
        }

        [WebMethod]
        public DataTable GetAllOutlets()
        {
            return _userService.GetAllOutlets();
        }

        [WebMethod]
        public bool UpdateOutlet(int outletId, string outletName, string email, string phone, string address)
        {
            return _userService.UpdateOutlet(outletId, outletName, email, phone, address);
        }

        [WebMethod]
        public bool DeleteOutlet(int outletId)
        {
            return _userService.DeleteOutlet(outletId);
        }


        // ----------------------------------------------------------------------
        // Product Service Methods
        // ----------------------------------------------------------------------

        [WebMethod]
        public bool AddProduct(string name, string category, decimal price, int stock, string imageUrl)
        {
            return _productService.AddProduct(name, category, price, stock, imageUrl);
        }

        [WebMethod]
        public bool EditProduct(int productId, string name, string category, decimal price, int stock, string imageUrl)
        {
            return _productService.EditProduct(productId, name, category, price, stock, imageUrl);
        }

        [WebMethod]
        public bool DeleteProduct(int productId)
        {
            return _productService.DeleteProduct(productId);
        }

        [WebMethod]
        public DataTable GetAllProducts()
        {
            return _productService.GetAllProducts();
        }

        [WebMethod]
        public DataTable GetProductById(int productId)
        {
            return _productService.GetProductById(productId);
        }


        // ----------------------------------------------------------------------
        // Order Service Methods
        // ----------------------------------------------------------------------

        [WebMethod]
        public bool CreateOrder(int userId, int productId, int quantity)
        {
            return _orderService.CreateOrder(userId, productId, quantity);
        }

        [WebMethod]
        public DataTable GetAllOrders()
        {
            return _orderService.GetAllOrders();
        }

        [WebMethod]
        public DataTable GetOrdersByUser(int userId)
        {
            return _orderService.GetOrdersByUser(userId);
        }


        // ----------------------------------------------------------------------
        // Stock Service Methods
        // ----------------------------------------------------------------------

        [WebMethod]
        public bool UpdateStock(int productId, int newStock)
        {
            return _stockService.UpdateStock(productId, newStock);
        }

        [WebMethod]
        public DataTable CheckStockAvailability(int productId)
        {
            return _stockService.CheckStockAvailability(productId);
        }

        [WebMethod]
        public bool DecreaseStock(int productId, int quantity)
        {
            return _stockService.DecreaseStock(productId, quantity);
        }


        // ----------------------------------------------------------------------
        // Admin Service Methods
        // ----------------------------------------------------------------------

        [WebMethod]
        public DataTable GetDashboardStats()
        {
            return _adminService.GetDashboardStats();
        }

        [WebMethod]
        public DataTable GetAllUsers()
        {
            return _adminService.GetAllUsers();
        }

        [WebMethod]
        public bool DeleteUser(int userId)
        {
            return _adminService.DeleteUser(userId);
        }

        [WebMethod]
        public bool UpdateUserRole(int userId, int newRole)
        {
            return _adminService.UpdateUserRole(userId, newRole);
        }
    }
}