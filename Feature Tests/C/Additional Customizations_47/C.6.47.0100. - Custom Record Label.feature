Feature: User Interface: The system shall provide the ability to configure and display a piped Custom Record Label alongside the record identifier.

    As a REDCap end user
    I want to set a Custom Record Label for my project
    So that piped field values are displayed next to each record identifier to help identify records

    Scenario: C.6.47.0100 Configure and display a piped Custom Record Label alongside the record identifier
        #SETUP
        Given I login to REDCap with the user "Test_Admin"

        #SETUP_PROJECT: Create a blank project
        When I click on the link labeled "New Project"
        And I enter "C.6.47.0100" into the input field labeled "Project title"
        And I select "Practice / Just for fun" on the dropdown field labeled "Project's purpose"
        And I click on the radio labeled "Empty project (blank slate)"
        And I click on the button labeled "Create Project"
        Then I should see "Your new REDCap project has been created"

        #SETUP_FIELDS: Add the fields that will be piped into the Custom Record Label
        When I click on the link labeled "Designer"
        And I click on the link labeled "Form 1"
        Then I should see a field named "Record ID"

        When I click on the Add Field input button below the field named "Record ID"
        And I select "Text Box (Short Text, Number, Date/Time, ...)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Name" into the Field Label of the open "Add New Field" dialog box
        And I enter "name" into the Variable Name of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Name"

        When I click on the Add Field input button below the field named "Name"
        And I select "Text Box (Short Text, Number, Date/Time, ...)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Email" into the Field Label of the open "Add New Field" dialog box
        And I enter "email" into the Variable Name of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Email"

        #SETUP_DATA: Create two records with distinct values for the piped fields
        When I click on the link labeled "Add / Edit Records"
        And I click on the button labeled "Add new record"
        And I enter "Test User1" into the input field labeled "Name"
        And I enter "user1@test.edu" into the input field labeled "Email"
        And I click on the button labeled "Save & Exit Form"
        Then I should see "Record ID 1 successfully added"

        When I click on the link labeled "Add / Edit Records"
        And I click on the button labeled "Add new record"
        And I enter "Test User2" into the input field labeled "Name"
        And I enter "user2@test.edu" into the input field labeled "Email"
        And I click on the button labeled "Save & Exit Form"
        Then I should see "Record ID 2 successfully added"

        #VERIFY: No Custom Record Label is displayed by default
        When I click on the link labeled "Record Status Dashboard"
        Then I should NOT see "Test User1"
        And I should NOT see "Test User2"

        #FUNCTIONAL_REQUIREMENT: Configure a Custom Record Label that pipes a field value
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional Customizations"
        Then I should see "Set a Custom Record Label"
        And I should see "Custom Record Label:"

        When I check the checkbox labeled "Set a Custom Record Label"
        And I click on the field labeled "Custom Record Label:"
        And I enter "[name]" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see "Success! Your changes have been saved."

        #VERIFY: The piped value is displayed alongside the record identifier on the Record Status Dashboard
        When I click on the link labeled "Record Status Dashboard"
        Then I should see "Test User1"
        And I should see "Test User2"
        And I should NOT see "[name]"

        #VERIFY: The piped value is displayed alongside the record identifier on the Record Home Page and data entry form
        When I click on the link labeled "Add / Edit Records"
        And I select "1 Test User1" on the dropdown field labeled "select record"
        Then I should see "Test User1"

        When I click the bubble for the row labeled "Form 1" on the column labeled "Status"
        Then I should see "Test User1"

        #FUNCTIONAL_REQUIREMENT: Modify the Custom Record Label to pipe a different field combined with static text
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional Customizations"
        And I click on the field labeled "Custom Record Label:"
        And I enter "Cohort A - [email]" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see "Success! Your changes have been saved."

        When I click on the link labeled "Record Status Dashboard"
        Then I should see "Cohort A - user1@test.edu"
        And I should see "Cohort A - user2@test.edu"
        And I should NOT see "[email]"
        And I should NOT see "Test User1"

        #VERIFY: The change is logged
        When I click on the link labeled "Logging"
        Then I should see a table header and rows containing the following values in the logging table:
            | Time / Date      | Username   | Action        | List of Data Changes OR Fields Exported |
            | mm/dd/yyyy hh:mm | test_admin | Manage/Design | Make project customizations             |

        #FUNCTIONAL_REQUIREMENT: Remove the Custom Record Label
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional Customizations"
        And I uncheck the checkbox labeled "Set a Custom Record Label"
        And I click on the button labeled "Save"
        Then I should see "Success! Your changes have been saved."

        When I click on the link labeled "Record Status Dashboard"
        Then I should NOT see "Cohort A"
        And I should NOT see "user1@test.edu"
        And I should NOT see "Test User1"
#END
