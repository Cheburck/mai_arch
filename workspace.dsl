workspace "Conference Management System" "Architecture of a conference website similar to Eventboost" {

    model {

        // Users
        speaker = person "Speaker" "User who creates talks and participates in conferences"

        attendee = person "Attendee" "User who browses talks and conferences"

        admin = person "Administrator" "Manages conferences and talks"

        // External systems
        emailService = softwareSystem "Email Service" "External service for sending notifications"

        // Main system
        conferenceSystem = softwareSystem "Conference Management System" "System for managing conferences, talks and users" {

            webApp = container "Web Application" "Provides web interface for users to interact with the system" "React"

            api = container "Backend API" "Provides REST API for managing users, talks and conferences" "ASP.NET Core"

            database = container "Database" "Stores users, talks, conferences and their relations" "PostgreSQL"

            webApp -> api "Uses API" "HTTPS/REST"

            api -> database "Reads and writes data" "SQL / Entity Framework"

            api -> emailService "Sends notifications" "SMTP"
        }

        // User interactions
        speaker -> webApp "Creates talks and participates in conferences"

        attendee -> webApp "Browses talks and conferences"

        admin -> webApp "Manages conferences"
    }

    views {

        systemContext conferenceSystem "SystemContext" "Shows the system in its environment" {
            include *
            autolayout lr
        }

        container conferenceSystem "Containers" "Shows containers inside the system" {
            include *
            autolayout lr
        }

        dynamic conferenceSystem "AddTalkToConferenceScenario" "Speaker adds a talk to a conference" {

            speaker -> webApp "Adds talk to conference"

            webApp -> api "POST /conferences/{id}/talks"

            api -> database "Load talk"

            api -> database "Create talk-conference relation"

            api -> emailService "Send notification"

            api -> webApp "Return result"
        }

        theme default
    }
}