using System;
using System.Data.Entity;
using System.Reflection;
using System.Security.Claims;
using System.Threading.Tasks;
using System.Web;
using Microsoft.AspNet.Identity;
using Microsoft.AspNet.Identity.EntityFramework;
using Microsoft.AspNet.Identity.Owin;
using Microsoft.Owin.Security;

using WASP26.Models;

namespace WASP26.Models
{
    // You can add User data for the user by adding more properties to your User class, please visit https://go.microsoft.com/fwlink/?LinkID=317594 to learn more.
    public class ApplicationUser : IdentityUser
    {
        //Adding New Properties FirstName, LastName, and BirthDate
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Agency {  get; set; }
        public int SecurityPin { get; set; }
        public DateTime? BirthDate { get; set; }
        public string PersonalContactInfo { get; set; }
        public string SecurityQuestion1 { get; set; }
        public string SecurityQuestion2 { get; set; }
        public string SecurityQuestion3 { get; set; }
        public string SecurityAnswer1 { get; set; }
        public string SecurityAnswer2 { get; set; }
        public string SecurityAnswer3 { get; set; }

        public ClaimsIdentity GenerateUserIdentity(ApplicationUserManager manager)
        {
            // Note the authenticationType must match the one defined in CookieAuthenticationOptions.AuthenticationType
            var userIdentity = manager.CreateIdentity(this, DefaultAuthenticationTypes.ApplicationCookie);
            // Add custom user claims here
            return userIdentity;
        }

        public Task<ClaimsIdentity> GenerateUserIdentityAsync(ApplicationUserManager manager)
        {
            return Task.FromResult(GenerateUserIdentity(manager));
        }
    }

    public class ApplicationRole : IdentityRole
    {
        public string RoleName { get; set; }
        public string NormalizedName { get; set; }
        public string Description { get; set; }
        public bool IsActive { get; set; }
        public bool IsExternal {  get; set; }
        public string GroupName { get; set; }
        public string Department {  get; set; }
        public int SecurityLevel { get; set; }
        public DateTime? CreatedDate { get; set; }

    }

    public class ApplicationUserRole : IdentityUserRole 
    {
        public int AreaID { get; set; }
        public DateTime AssignedDate { get; set; } // Custom field for when the role was assigned
        public string AssignedBy { get; set; }    // Custom field for tracking who assigned the role
    }

    public class ApplicationDbContext : IdentityDbContext<ApplicationUser>
    {
        public ApplicationDbContext()
            : base("DefaultConnection", throwIfV1Schema: false)
        {
           
        }
        public static ApplicationDbContext Create()
        {
            return new ApplicationDbContext();
        }
        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            // This needs to go before the other rules!
            base.OnModelCreating(modelBuilder);

            //Instead of Writing the Schema in Each ToTable Method we can configure the same
            //Configure default schema as dbo
            modelBuilder.HasDefaultSchema("dbo");
            //Now Comment the below Statements
            //modelBuilder.Entity<ApplicationUser>().ToTable("User", "dbo");
            //modelBuilder.Entity<IdentityRole>().ToTable("Role", "dbo");
            //modelBuilder.Entity<IdentityUserRole>().ToTable("UserRole", "dbo");
            //modelBuilder.Entity<IdentityUserClaim>().ToTable("Claim", "dbo");
            //modelBuilder.Entity<IdentityUserLogin>().ToTable("Login", "dbo");
            //Use the below Statements
            modelBuilder.Entity<ApplicationUser>().ToTable("App_Users", "dbo");


            modelBuilder.Entity<IdentityRole>().ToTable("App_Roles", "dbo");

            modelBuilder.Entity<IdentityUserRole>().ToTable("App_UsersInRoles", "dbo");
            modelBuilder.Entity<ApplicationUserRole>().Property(ur => ur.AssignedDate).HasColumnName("RoleAssignedDate");
            modelBuilder.Entity<ApplicationUserRole>().Property(ur => ur.AssignedBy).HasColumnName("RoleAssignedBy");
            modelBuilder.Entity<ApplicationUserRole>().Property(ur => ur.AreaID).HasColumnName("AssignedAreaID");


            // Other configurations...


            modelBuilder.Entity<IdentityUserClaim>().ToTable("App_Claim", "dbo");
            modelBuilder.Entity<IdentityUserLogin>().ToTable("App_Login", "dbo");

            modelBuilder.Entity<ApplicationUser>().Property(u => u.Id).HasColumnName("UserId");

            modelBuilder.Entity<IdentityRole>().Property(u => u.Name).HasColumnName("RoleName");
            modelBuilder.Entity<IdentityRole>().Property(u => u.Id).HasColumnName("RoleID");

        }
       
    }
}

#region Helpers
namespace WASP26
{
    public static class IdentityHelper
    {
        // Used for XSRF when linking external logins
        public const string XsrfKey = "XsrfId";

        public const string ProviderNameKey = "providerName";
        public static string GetProviderNameFromRequest(HttpRequest request)
        {
            return request.QueryString[ProviderNameKey];
        }

        public const string CodeKey = "code";
        public static string GetCodeFromRequest(HttpRequest request)
        {
            return request.QueryString[CodeKey];
        }

        public const string UserIdKey = "userId";
        public static string GetUserIdFromRequest(HttpRequest request)
        {
            return HttpUtility.UrlDecode(request.QueryString[UserIdKey]);
        }

        public static string GetResetPasswordRedirectUrl(string code, HttpRequest request)
        {
            var absoluteUri = "/Account/ResetPassword?" + CodeKey + "=" + HttpUtility.UrlEncode(code);
            return new Uri(request.Url, absoluteUri).AbsoluteUri.ToString();
        }

        public static string GetUserConfirmationRedirectUrl(string code, string userId, HttpRequest request)
        {
            var absoluteUri = "/Account/Confirm?" + CodeKey + "=" + HttpUtility.UrlEncode(code) + "&" + UserIdKey + "=" + HttpUtility.UrlEncode(userId);
            return new Uri(request.Url, absoluteUri).AbsoluteUri.ToString();
        }

        private static bool IsLocalUrl(string url)
        {
            return !string.IsNullOrEmpty(url) && ((url[0] == '/' && (url.Length == 1 || (url[1] != '/' && url[1] != '\\'))) || (url.Length > 1 && url[0] == '~' && url[1] == '/'));
        }

        public static void RedirectToReturnUrl(string returnUrl, HttpResponse response)
        {
            if (!String.IsNullOrEmpty(returnUrl) && IsLocalUrl(returnUrl))
            {
                response.Redirect(returnUrl);
            }
            else
            {
                response.Redirect("~/_App/HomeIndex");
            }
        }
    }
}
#endregion
