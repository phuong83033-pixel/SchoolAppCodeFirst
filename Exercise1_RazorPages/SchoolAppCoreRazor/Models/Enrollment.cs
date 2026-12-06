using System;
using System.ComponentModel.DataAnnotations.Schema;
using System.Collections.Generic;
using System.Linq;

namespace SchoolAppCoreRazor.Models
{
    public class Enrollment
    {
        public int EnrollmentID { get; set; }
        public int CourseID { get; set; }
        public int StudentID { get; set; }
        [Column(TypeName = "decimal(18,2)")]
        public decimal Grade { get; set; }
        public Course? Course { get; set; }
        public Student? Student { get; set; }
    }
}
