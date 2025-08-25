using System;
using System.Collections.Generic;
using System.Web.UI;

namespace PortfolioWebsite
{
    public partial class Portfolio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPortfolioData();
                LoadSkills();
                LoadEducation();
                LoadExperience();
            }
        }

        private void LoadPortfolioData()
        {
            // Personal Information
            lblName.Text = "Nahian Zarif";
            lblDescription.Text = "Computer Science & Engineering Student at KUET with a passion for software development, problem-solving, and creating innovative technological solutions. Skilled in multiple programming languages and eager to contribute to meaningful projects.";
            lblAboutMe.Text = "I am Nahian Zarif, a dedicated Computer Science & Engineering student currently in my 3rd year at Khulna University of Engineering & Technology (KUET). I have a strong foundation in programming, algorithms, and software development. My goal is to leverage technology to solve real-world problems and contribute to innovative software solutions that make a positive impact on society.";

            // Personal Details
            lblPersonalName.Text = "Nahian Zarif";
            lblEmail.Text = "nahianzarif.100@gmail.com";
            lblSpecialty.Text = "Software Development & Problem Solving";
            lblLocation.Text = "Khulna, Bangladesh";

            // Additional Info
            lblAge.Text = "3rd Year";
            lblExperience.Text = "3.75/4.00";
            lblProjects.Text = "15+ Completed";
            lblAvailability.Text = "Available for Internships";

            // Set profile image
            imgProfile.ImageUrl = "~/images/school-removebg-preview.png";
        }

        private void LoadSkills()
        {
            // Create skills data
            List<SkillItem> skills = new List<SkillItem>
            {
                new SkillItem
                {
                    Icon = "fas fa-code",
                    Title = "Programming Languages",
                    Description = "Proficient in C++, Java, Python, C#, and JavaScript. Strong understanding of object-oriented programming, data structures, and algorithms with practical application in various projects."
                },
                new SkillItem
                {
                    Icon = "fas fa-database",
                    Title = "Database & Backend",
                    Description = "Experience with SQL Server, MySQL, and MongoDB. Skilled in backend development using ASP.NET, Node.js, and RESTful API design for scalable web applications."
                },
                new SkillItem
                {
                    Icon = "fas fa-laptop-code",
                    Title = "Web Development",
                    Description = "Full-stack web development using HTML5, CSS3, JavaScript, React.js, and ASP.NET. Creating responsive, user-friendly interfaces with modern design principles."
                },
                new SkillItem
                {
                    Icon = "fas fa-brain",
                    Title = "Problem Solving",
                    Description = "Strong analytical and problem-solving skills demonstrated through competitive programming, algorithm challenges, and academic projects. Experienced in software debugging and optimization."
                }
            };

            rptSkills.DataSource = skills;
            rptSkills.DataBind();
        }

        private void LoadEducation()
        {
            // Create education data
            List<EducationItem> education = new List<EducationItem>
            {
                new EducationItem
                {
                    Title = "Master in Computer Engineering",
                    Institution = "Harvard University",
                    Year = "2027-28",
                    Description = "Dreaming big and aiming for the stars. Working hard to achieve this goal and make our future bright together."
                },
                new EducationItem
                {
                    Title = "Honours in Computer Engineering",
                    Institution = "Khulna University of Engineering and Technology",
                    Year = "2021-Present",
                    Description = "Currently pursuing my undergraduate degree with dedication and excellence. Learning skills that will help us build a wonderful future."
                },
                new EducationItem
                {
                    Title = "Higher Secondary Certificate",
                    Institution = "Notre Dame College",
                    Year = "2019-21",
                    Description = "Successfully completed from this prestigious institution. Proud to be an alumnus and committed to upholding its values."
                }
            };

            rptEducation.DataSource = education;
            rptEducation.DataBind();
        }

        private void LoadExperience()
        {
            // Create experience data
            List<ExperienceItem> experience = new List<ExperienceItem>
            {
                new ExperienceItem
                {
                    Title = "Masters in Single Life",
                    Duration = "21 Years of Pure Experience",
                    Description = "Successfully maintained single status for 21 years, which means you will be incredibly special and the first person to capture my heart completely."
                },
                new ExperienceItem
                {
                    Title = "PhD in Relationship Goals",
                    Duration = "Learned through Movies & Real Life",
                    Description = "Extensively studied how to make relationships work by watching countless romantic films and observing happy couples. Ready to implement all the best practices."
                },
                new ExperienceItem
                {
                    Title = "Expert in Avoiding Heartbreak",
                    Duration = "Lifetime Achievement",
                    Description = "Maintained distance from casual relationships and temporary attractions. This experience ensures I know the value of true love and commitment."
                }
            };

            rptExperience.DataSource = experience;
            rptExperience.DataBind();
        }

        // Event Handlers for Button Clicks
        protected void btnProposal_Click(object sender, EventArgs e)
        {
            string script = @"
                alert('💍 Thank you for considering my proposal! My heart is filled with hope and love. Please take your time to think about our beautiful future together. ❤️');
                window.location.href = '#contact';
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "ProposalScript", script, true);
        }

        protected void btnDownloadCV_Click(object sender, EventArgs e)
        {
            string script = @"
                alert('📄 My heart is my CV, and it\'s already downloaded in your memories! But if you need a formal CV, please contact me personally. ❤️');
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "DownloadScript", script, true);
        }

        protected void btnMarryMe_Click(object sender, EventArgs e)
        {
            string script = @"
                if(confirm('💍 Will you marry me? This is the most important question of my life. Click OK if your answer brings hope to my heart! ❤️')) {
                    alert('🎉 You just made me the happiest person alive! Let\'s plan our beautiful future together! Please contact me so we can discuss our next steps. ❤️✨');
                    window.location.href = '#contact';
                } else {
                    alert('💔 I understand... but my heart will keep hoping. Maybe someday you\'ll change your mind. I\'ll be waiting! ❤️');
                }
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MarriageProposalScript", script, true);
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtName.Text) ||
                    string.IsNullOrWhiteSpace(txtEmail.Text) ||
                    string.IsNullOrWhiteSpace(txtMessage.Text))
                {
                    ShowMessage("Please fill in all fields before sending your message! ❤️", "error");
                    return;
                }

                string senderName = txtName.Text.Trim();
                string senderEmail = txtEmail.Text.Trim();
                string message = txtMessage.Text.Trim();

                ProcessContactMessage(senderName, senderEmail, message);

                txtName.Text = "";
                txtEmail.Text = "";
                txtMessage.Text = "";

                ShowMessage($"Thank you {senderName}! Your message has touched my heart. I will respond to you very soon at {senderEmail}. ❤️", "success");
            }
            catch (Exception ex)
            {
                ShowMessage("Something went wrong while sending your message. Please try again! 💔", "error");
                System.Diagnostics.Debug.WriteLine($"Contact form error: {ex.Message}");
            }
        }

        private void ProcessContactMessage(string name, string email, string message)
        {
            System.Threading.Thread.Sleep(1000); // Simulate processing
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;

            string cssClass = type == "success" ? "alert alert-success" : "alert alert-error";
            lblMessage.CssClass = cssClass;

            string script = $@"
                document.addEventListener('DOMContentLoaded', function() {{
                    var messageLabel = document.getElementById('{lblMessage.ClientID}');
                    if (messageLabel) {{
                        messageLabel.style.padding = '15px';
                        messageLabel.style.marginTop = '15px';
                        messageLabel.style.borderRadius = '10px';
                        messageLabel.style.fontWeight = '500';
                        messageLabel.style.textAlign = 'center';
                        
                        if ('{type}' === 'success') {{
                            messageLabel.style.backgroundColor = '#d4edda';
                            messageLabel.style.color = '#155724';
                            messageLabel.style.border = '1px solid #c3e6cb';
                        }} else {{
                            messageLabel.style.backgroundColor = '#f8d7da';
                            messageLabel.style.color = '#721c24';
                            messageLabel.style.border = '1px solid #f5c6cb';
                        }}
                        
                        setTimeout(function() {{
                            messageLabel.style.transition = 'opacity 0.5s ease';
                            messageLabel.style.opacity = '0';
                            setTimeout(function() {{
                                messageLabel.style.display = 'none';
                            }}, 500);
                        }}, 5000);
                    }}
                }});
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MessageScript", script, true);
        }
    }

    // Data classes for binding
    public class SkillItem
    {
        public string Icon { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
    }

    public class EducationItem
    {
        public string Title { get; set; }
        public string Institution { get; set; }
        public string Year { get; set; }
        public string Description { get; set; }
    }

    public class ExperienceItem
    {
        public string Title { get; set; }
        public string Duration { get; set; }
        public string Description { get; set; }
    }
}
