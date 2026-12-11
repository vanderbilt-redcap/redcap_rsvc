Feature: B.3.40.0400. - User Interface: The system shall allow users to configure the title and instructions displayed on individual surveys.

URS ID: URS.40.0400.
Requirement: User Interface: The system shall allow users to configure the title and instructions displayed on individual surveys.
FRS ID: B.3.40.0400.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure the title and instructions displayed on individual surveys.
Functional Design Description: REDCap provides Survey Title and Survey Instructions fields in each instrument's survey settings. Saved titles and instructions are displayed to respondents independently for each survey.

    As a REDCap end user
    I want to configure the title and instructions for individual surveys
    So that respondents see the appropriate information for each survey

    Scenario: B.3.40.0400.100 Configure and update titles and instructions displayed on individual surveys
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0400.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the title and instructions for the first survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I enter "Contact Information Survey" into the input field labeled "Survey Title"
        And I enter "Please provide your contact information in the fields below." into the textarea field labeled "Survey Instructions"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##ACTION: Configure a different title and instructions for the second survey
        When I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I enter "Participant Details Survey" into the input field labeled "Survey Title"
        And I enter "Please review your participant details before submitting this survey." into the textarea field labeled "Survey Instructions"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Both survey titles persist in their individual settings
        When I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        Then I verify "Contact Information Survey" is within the input field labeled "Survey Title"
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I verify "Participant Details Survey" is within the input field labeled "Survey Title"

        ##VERIFY: The first survey displays its configured title and instructions to respondents
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Contact Information Survey"
        And I should see "Please provide your contact information in the fields below."
        And I should NOT see "Participant Details Survey"
        And I should NOT see "Please review your participant details before submitting this survey."

        ##VERIFY: The second survey displays only its own title and instructions
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Participant Details Survey"
        And I should see "Please review your participant details before submitting this survey."
        And I should NOT see "Contact Information Survey"
        And I should NOT see "Please provide your contact information in the fields below."

        ##ACTION: Update the first survey's title and instructions
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        And I enter "Updated Contact Survey" into the input field labeled "Survey Title"
        And I enter "Please confirm your current contact information before submitting." into the textarea field labeled "Survey Instructions"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Reopening the first survey shows the updated title and instructions rather than the old values
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Updated Contact Survey"
        And I should see "Please confirm your current contact information before submitting."
        And I should NOT see "Contact Information Survey"
        And I should NOT see "Please provide your contact information in the fields below."

        ##VERIFY: Updating the first survey does not change the second survey's displayed title or instructions
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Participant Details Survey"
        And I should see "Please review your participant details before submitting this survey."
        And I should NOT see "Updated Contact Survey"
        And I should NOT see "Please confirm your current contact information before submitting."

        When I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I click on the button labeled "Close survey"
        Then I should see "You may now close this tab/window"
#END
