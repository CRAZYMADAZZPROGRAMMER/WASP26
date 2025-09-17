namespace WASP26.Migrations
{
    using System;
    using System.Collections.Generic;
    using System.Data.Entity;
    using System.Data.Entity.Migrations;
    using System.Linq;
    using WASP26.Models;

    internal sealed class Configuration : DbMigrationsConfiguration<WASP26.Models.ApplicationDbContext>
    {
        public Configuration()
        {
            AutomaticMigrationsEnabled = true;
            AutomaticMigrationDataLossAllowed = true; // Allow data loss
            ContextKey = "WASP26.Models.ApplicationDbContext";
        }

        protected override void Seed(WASP26.Models.ApplicationDbContext context)
        {
            //  This method will be called after migrating to the latest version.

            //  You can use the DbSet<T>.AddOrUpdate() helper extension method
            //  to avoid creating duplicate seed data.

           
        }
    }
}
