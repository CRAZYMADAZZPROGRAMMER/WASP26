using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WASP26.Models
{
    public class wTask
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
}