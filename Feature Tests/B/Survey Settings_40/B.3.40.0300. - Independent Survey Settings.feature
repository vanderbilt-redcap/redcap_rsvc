Feature: B.3.40.0300. - User Interface: The system shall allow users to independently configure survey settings for each data collection instrument enabled as a survey.

URS ID: URS.40.0300.
Requirement: User Interface: The system shall allow users to independently configure survey settings for each data collection instrument enabled as a survey.
FRS ID: B.3.40.0300.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to independently configure survey settings for each data collection instrument enabled as a survey.
Functional Design Description: REDCap provides access through Online Designer for each enabled instrument and allows users to configure and save settings independently. Respondents see each survey's configured question numbering and can access only active surveys.

    As a REDCap end user
    I want to configure survey settings separately for each instrument
    So that changing one survey does not change another survey in the same project

    Scenario: B.3.40.0300.100 Save and update survey settings independently for two instruments
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0300.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the first instrument as an active survey with custom question numbering
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Custom numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##SETUP: Assign recognizable custom numbers to the first survey's questions
        When I click on the link labeled "Text Validation"
        And I click on the button labeled "Dismiss"
        And I click on the Edit image for the field named "Phone Number"
        And I enter "10" into the input field labeled "Question Number"
        And I click on the button labeled "Save"
        And I wait for 2 seconds
        And I click on the Edit image for the field named "Email"
        And I enter "20" into the input field labeled "Question Number"
        And I click on the button labeled "Save"
        Then I should see "[10] Field Name: phone_number"
        And I should see "[20] Field Name: email"

        ##ACTION: Configure the second instrument with different survey settings
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Offline" on the dropdown field labeled "Survey Status"
        And I select "Auto numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Saving the second survey did not change the first survey
        When I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        Then I should see the dropdown field labeled "Survey Status" with the option "Survey Active" selected
        And I should see the dropdown field labeled "Question Numbering" with the option "Custom numbered" selected

        ##VERIFY: The second survey retained its own settings
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see the dropdown field labeled "Survey Status" with the option "Survey Offline" selected
        And I should see the dropdown field labeled "Question Numbering" with the option "Auto numbered" selected

        ##VERIFY: The active survey opens and displays its custom question numbers
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 10 | Phone Number  |
            | 20 | Email |
        And I should see a button labeled "Submit"
        And I should NOT see "Thank you for your interest, but this survey is not currently active."

        ##VERIFY: The second survey is unavailable to respondents while offline
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Thank you for your interest, but this survey is not currently active."
        And I should NOT see a button labeled "Submit"

        ##ACTION: Change the first survey without modifying the second survey
        When I return to the REDCap page I opened the survey from        
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        And I select "Survey Offline" on the dropdown field labeled "Survey Status"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The first survey saved the change and retained its question numbering
        When I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        Then I should see the dropdown field labeled "Survey Status" with the option "Survey Offline" selected
        And I should see the dropdown field labeled "Question Numbering" with the option "Custom numbered" selected

        ##VERIFY: The second survey's settings remain unchanged
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see the dropdown field labeled "Survey Status" with the option "Survey Offline" selected
        And I should see the dropdown field labeled "Question Numbering" with the option "Auto numbered" selected

        ##ACTION: Activate only the second survey to verify its automatic numbering
        When I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Activating the second survey does not reactivate the first survey
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Thank you for your interest, but this survey is not currently active."
        And I should NOT see a button labeled "Submit"

        ##VERIFY: The second survey opens with automatic rather than custom question numbers
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 1 | Name     |
            | 2 | Text box |
        And I should see a button labeled "Submit"
        And I should NOT see "Thank you for your interest, but this survey is not currently active."

        When I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I click on the button labeled "Close survey"
        Then I should see "You may now close this tab/window"
#END
