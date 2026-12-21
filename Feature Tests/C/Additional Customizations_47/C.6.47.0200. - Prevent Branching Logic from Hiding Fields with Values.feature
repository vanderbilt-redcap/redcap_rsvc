Feature: C.6.47.0200. User Interface: The system shall support the ability to prevent branching logic from hiding fields that have values.
    As a REDCap end user
    I want to see that 'Prevent branching logic from hiding fields that have values' is working as expected

    Scenario: C.6.47.0200.100 Prevent branching logic from hiding fields that have values
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "C.6.47.0200.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_3.14.xml", and clicking the "Create Project" button

        ##ACTION: Enable 'Prevent branching logic from hiding fields that have values'
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional customizations"
        And I check the checkbox labeled "Prevent branching logic from hiding fields that have values"
        And I click on the button labeled "Save"

        ##VERIFY_LOG
        When I click on the link labeled "Logging"
        Then I should see a table header and row containing the following values in the logging table:
            | Time / Date      | Username   | Action        | List of Data Changes OR Fields Exported |
            | mm/dd/yyyy hh:mm | test_admin | Manage/Design | Make project customizations             |

        ##ACTION: Add branching logic to Email so it shows only while Name is blank
        When I click on the link labeled "Designer"
        And I click on the link labeled "Text Validation"
        And I click on the icon labeled "Branching Logic" in the row labeled "email"
        And I click on "" in the textarea field labeled "Advanced Branching Logic Syntax"
        And I clear field and enter "[name]=''" in the textarea field labeled "Logic Editor"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see "Branching logic: [name]=''" within the field with variable name "email"

        ##VERIFY: An empty Email is hidden by branching logic, but an Email with a value stays visible
        # Record 3 has an empty Text Validation form in Event 1
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "3" and click on the bubble
        Then I should see a field labeled "Email"
        When I enter "John" into the data entry form field labeled "Name"
        Then I should NOT see a field labeled "Email"
        When I clear field and enter "" into the data entry form field labeled "Name"
        Then I should see a field labeled "Email"
        When I enter "John@email.com" into the data entry form field labeled "Email"
        And I enter "John" into the data entry form field labeled "Name"
        Then I should see an icon labeled "Field should be hidden by branching logic but is shown because it has a value" in the row labeled "Email"
        And I click on the button labeled "Save & Exit Form"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
