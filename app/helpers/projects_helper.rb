module ProjectsHelper
    def project_status(project)
        project.archived? ? "Archived" : "Active"
    end
end
