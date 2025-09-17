namespace WASP26.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class NewDBtry3_5FINAL : DbMigration
    {
        public override void Up()
        {
            RenameTable(name: "dbo.a3Roles", newName: "App_Roles");
            RenameTable(name: "dbo.a3UserRoles", newName: "App_UsersInRoles");
            RenameTable(name: "dbo.a3User", newName: "App_Users");
            RenameTable(name: "dbo.a3Claim", newName: "App_Claim");
            RenameTable(name: "dbo.a3Login", newName: "App_Login");
            AddColumn("dbo.App_Users", "Agency", c => c.String());
            AddColumn("dbo.App_Users", "SecurityPin", c => c.Int(nullable: false));
            AddColumn("dbo.App_Users", "PersonalContactInfo", c => c.String());
            AddColumn("dbo.App_Users", "SecurityQuestion1", c => c.String());
            AddColumn("dbo.App_Users", "SecurityQuestion2", c => c.String());
            AddColumn("dbo.App_Users", "SecurityQuestion3", c => c.String());
            AddColumn("dbo.App_Users", "SecurityAnswer1", c => c.String());
            AddColumn("dbo.App_Users", "SecurityAnswer2", c => c.String());
            AddColumn("dbo.App_Users", "SecurityAnswer3", c => c.String());
        }
        
        public override void Down()
        {
            DropColumn("dbo.App_Users", "SecurityAnswer3");
            DropColumn("dbo.App_Users", "SecurityAnswer2");
            DropColumn("dbo.App_Users", "SecurityAnswer1");
            DropColumn("dbo.App_Users", "SecurityQuestion3");
            DropColumn("dbo.App_Users", "SecurityQuestion2");
            DropColumn("dbo.App_Users", "SecurityQuestion1");
            DropColumn("dbo.App_Users", "PersonalContactInfo");
            DropColumn("dbo.App_Users", "SecurityPin");
            DropColumn("dbo.App_Users", "Agency");
            RenameTable(name: "dbo.App_Login", newName: "a3Login");
            RenameTable(name: "dbo.App_Claim", newName: "a3Claim");
            RenameTable(name: "dbo.App_Users", newName: "a3User");
            RenameTable(name: "dbo.App_UsersInRoles", newName: "a3UserRoles");
            RenameTable(name: "dbo.App_Roles", newName: "a3Roles");
        }
    }
}
