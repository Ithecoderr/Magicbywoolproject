using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.Services.Description;
using System.Web.SessionState;
using static System.Net.Mime.MediaTypeNames;

namespace Magicbywoolproject
{
    public class Global : HttpApplication
    {

        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }
        void Application_End(object sender, EventArgs e)
        {
            //  Code that runs on application shutdown
        }

        void Application_Error(object sender, EventArgs e)
        {
            // Code that runs when an unhandled error occurs
        }

        void Session_Start(object sender, EventArgs e)
        {
            // Code that runs when a new session is started
        }

        void Session_End(object sender, EventArgs e)
        {
            // Code that runs when a session ends. 
            // Note: The Session_End event is raised only when the sessionstate mode
            // is set to InProc in the Web.config file. If session mode is set to StateServer 
            // or SQLServer, the event is not raised.
        }

        static void RegisterRoutes(RouteCollection routes)
        {
            routes.MapPageRoute("Home", "", "~/Default.aspx");
            routes.MapPageRoute("Shop", "shop", "~/Shop.aspx");
            routes.MapPageRoute("Product", "product/{id}", "~/Product.aspx");
            routes.MapPageRoute("Login", "login", "~/Login.aspx");
            routes.MapPageRoute("Register", "register", "~/Register.aspx");
            routes.MapPageRoute("About", "about", "~/About.aspx");
        }
    }
}