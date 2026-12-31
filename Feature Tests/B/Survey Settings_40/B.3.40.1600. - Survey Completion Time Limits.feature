Feature: B.3.40.1600. - User Interface: The system shall allow users to configure time limits for completing individual surveys.

URS ID: URS.40.1600.
FRS ID: B.3.40.1600.
Functional Design Description: REDCap allows users to specify a time limit for survey completion relative to the survey invitation. The time limit applies to supported invitation methods and does not apply to public survey links or survey links distributed through Alerts & Notifications.
    As a REDCap project user I want to ensure that each invited participant has a defined time limit for completing the survey

    Scenario: B.3.40.1600.100 A participant can complete the survey before their invitation expires
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1600.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "5" into the input field labeled "minutes"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the link labeled "Compose survey invitation"
        And I enter "before@example.test" into the input field labeled "To:"
        And I click on the field labeled "Subject:"
        And I should see "Piping Editor"
        And I enter "Before the deadline" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Send Invitation"
        And I click on the button labeled "Leave page"
        And I wait for 5 seconds
        Then I should see "Record Home Page"
        And I should see "1 upcoming scheduled invitation"
        
        Given I click on the link labeled "Design"
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Phone Number"
        When I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

    Scenario: B.3.40.1600.200 An unopened invitation cannot start the survey after the time limit
    #This may not work with this method. May only be testable with ASIs.
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1600.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "minutes"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the link labeled "Compose survey invitation"
        And I enter "late@example.test" into the input field labeled "To:"
        And I click on the field labeled "Subject:"
        And I should see "Piping Editor"
        And I enter "After the deadline" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Send Invitation"
        # Force Background processes to complete before opening the survey
        And I wait for background processes to finish
        And I wait for 70 seconds
        And I wait for background processes to finish
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        
        #When I open the remembered survey link "late"
        Then I should see "the time limit for survey completion has been reached"
        And I should NOT see a button labeled "Submit"

    Scenario: B.3.40.1600.300 Invitations for the same survey expire relative to their own send times
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1600.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "minutes"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the link labeled "Compose survey invitation"
        And I enter "first@example.test" into the input field labeled "To:"
        And I click on the field labeled "Subject:"
        And I should see "Piping Editor"
        And I enter "First invitation" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Send Invitation"
        And I click on the button labeled "Leave page"
        Then I should see "Record Home Page"
        When I wait for background processes to finish
        And I wait for 70 seconds

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "2" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the link labeled "Compose survey invitation"
        And I enter "second@example.test" into the input field labeled "To:"
        And I click on the field labeled "Subject:"
        And I should see "Piping Editor"
        And I enter "Second invitation" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Send Invitation"
        And I click on the button labeled "Leave page"
        Then I should see "Record Home Page"
        When I wait for background processes to finish
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "the time limit for survey completion has been reached"
        And I should NOT see a button labeled "Submit"

        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "2" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see a button labeled "Submit"
        When I return to the REDCap page I opened the survey from
        And I wait for 70 seconds
        And I wait for background processes to finish
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "the time limit for survey completion has been reached"
        And I should NOT see a button labeled "Submit"

    Scenario: B.3.40.1600.400 The public survey link still accepts responses after the configured interval
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1600.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "minutes"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        Then I should see "Phone Number"
        When I return to the REDCap page I opened the survey from
        And I wait for 70 seconds
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

    Scenario: B.3.40.1600.500 A record-specific survey link sent in an alert still works after the configured interval
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1600.500" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "minutes"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Alerts & Notifications"
        And I click on the button labeled "Add New Alert"
        And I enter "Text Validation follow-up" into the input field labeled "Title of this alert:"
        And I click on the radio labeled "When a record is saved on a specific form/survey"
        And I select '"Text Validation" [Any event]' on the dropdown field labeled "-- choose an instrument/survey --"
        And I select "is saved with any form status" on the dropdown field labeled "is saved with any form status"
        And I click on the radio labeled "Send immediately"
        And I click on the field labeled "Subject"
        And I should see "Piping Editor"
        And I enter "Survey follow-up" into the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I enter "[survey-link:text_validation:Open follow-up survey]" into the textarea field labeled "Message:"
        And I enter "alert@example.test" into the field with the placeholder text of "jane@example.com; john@mysite.org"
        And I click on the button labeled "Save"
        Then I should see "Text Validation follow-up"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I enter "Alert recipient" into the input field labeled "Name"
        And I click on the button labeled "Save & Exit Form"
        And I wait for background processes to finish
        And I click on the link labeled "Alerts & Notifications"
        And I click on the link labeled "Notification Log"
        And I click on the icon labeled "Click to view notification" in the row labeled "Survey follow-up"
        Then I should see "alert@example.test"
        When I wait for 70 seconds
        And I wait for background processes to finish
        Then I should see "No notifications to list"
        When I click on the button labeled "View past notifications"
        And I click on the icon labeled "Click to view notification" in the row labeled "Survey follow-up"
        Then I should see "alert@example.test"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Phone Number"
        And I should see "Submit"
        And I should NOT see "the time limit for survey completion has been reached"

#END
