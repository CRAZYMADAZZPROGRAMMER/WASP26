using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(WASP26.Startup))]
namespace WASP26
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
