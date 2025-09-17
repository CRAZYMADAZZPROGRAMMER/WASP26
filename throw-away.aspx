<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="throw-away.aspx.cs" Inherits="WASP26.throw_away" %>
<%@ Register Src="Controls/CommentTable.ascx"  TagPrefix="comm" TagName="ct" %>
<%@ Register Src="Controls/MyMasterTasklist.ascx"  TagPrefix="task" TagName="mast" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

       <div class="row">
       <section  aria-labelledby="tasklistTitle">
           <task:mast runat="server">

           </task:mast>

       </section>
       </div>

    '





</asp:Content>
