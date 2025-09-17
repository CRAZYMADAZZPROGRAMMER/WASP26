//using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Text.Json;
using WASP26.Models;

namespace WASP26.Controls
{
    public partial class MyMasterTaskList : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindGrid();
            }

        }

        public class WTask
        {

            public int Id { get; set; }
            public string Username { get; set; }
            public string ProjectCategory { get; set; }
            public int Priority { get; set; } // 1-4
            public int Proximity { get; set; } // 1-4
            public int Urgency { get; set; } // 1-4
            public DateTime StartTime { get; set; }
            public DateTime? CloseTime { get; set; } // Nullable
            public DateTime DueTime { get; set; }
            public bool IsActive { get; set; }
            public bool IsClosed { get; set; }
            public bool IsHidden { get; set; }
            public string Status { get; set; }
        }

        private List<WTask> ReadTasks()
        {
            
            string filePath = Server.MapPath("~/App_Data/tasks.json");
            string json = File.ReadAllText(filePath);
            return JsonSerializer.Deserialize<List<WTask>>(json);
        }

        private void AddTask(WTask newTask)
        {
            var tasks = ReadTasks();
            newTask.Id = tasks.Any() ? tasks.Max(t => t.Id) + 1 : 1;
            tasks.Add(newTask);
            SaveTasks(tasks);
        }

        private void SaveTasks(List<WTask> tasks)
        {
            string filePath = Server.MapPath("~/App_Data/tasks.json");
            File.WriteAllText(filePath, JsonSerializer.Serialize(tasks));
        }


        private void UpdateTask(WTask updatedTask)
        {
            var tasks = ReadTasks();
            var task = tasks.FirstOrDefault(t => t.Id == updatedTask.Id);
            if (task != null)
            {
                task.Username = updatedTask.Username;
                task.ProjectCategory = updatedTask.ProjectCategory;
                task.Priority = updatedTask.Priority;
                task.Proximity = updatedTask.Proximity;
                task.Urgency = updatedTask.Urgency;
                task.Status = updatedTask.Status;
                task.StartTime = updatedTask.StartTime;
                task.DueTime = updatedTask.DueTime;
                task.IsActive = updatedTask.IsActive;
                task.IsClosed = updatedTask.IsClosed;
                task.IsHidden = updatedTask.IsHidden;
            }
            SaveTasks(tasks);
        }

        private void DeleteTask(int id)
        {
            var tasks = ReadTasks();
            var taskToRemove = tasks.FirstOrDefault(t => t.Id == id);
            if (taskToRemove != null)
            {
                tasks.Remove(taskToRemove);
            }
            SaveTasks(tasks);
        }


        private void BindGrid()
        {
            gvTasks.DataSource = ReadTasks();
            gvTasks.DataBind();
        }

        protected void btnAddTask_Click(object sender, EventArgs e)
        {
            var newTask = new WTask
            {
                Username = "newuser",
                ProjectCategory = "General",
                Priority = 1,
                Proximity = 1,
                Urgency = 1,
                StartTime = DateTime.Now,
                DueTime = DateTime.Now.AddDays(7),
                IsActive = true,
                IsClosed = false,
                IsHidden = false,
                Status = "Not Started"
            };
            AddTask(newTask);
            BindGrid();
        }

        protected void gvTasks_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int taskId = Convert.ToInt32(gvTasks.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvTasks.Rows[e.RowIndex];

            var updatedTask = new WTask
            {
                Id = taskId,
                Username = (row.FindControl("txtUsername") as TextBox).Text,
                ProjectCategory = (row.FindControl("txtProjectCategory") as TextBox).Text,
                // Populate other fields...
            };

            UpdateTask(updatedTask);
            gvTasks.EditIndex = -1;
            BindGrid();
        }

        protected void gvTasks_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTasks.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvTasks_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTasks.EditIndex = -1;
            BindGrid();
        }

        protected void gvTasks_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int taskId = Convert.ToInt32(gvTasks.DataKeys[e.RowIndex].Value);
            var tasks = ReadTasks();
            var taskToRemove = tasks.FirstOrDefault(t => t.Id == taskId);
            if (taskToRemove != null)
            {
                tasks.Remove(taskToRemove);
            }
            SaveTasks(tasks);
            BindGrid();
        }



    }
}