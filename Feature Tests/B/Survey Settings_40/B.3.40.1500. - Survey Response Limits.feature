Feature: B.3.40.1500. - User Interface: The system shall allow users to configure response limits for individual surveys.

For details, see Change Log Record 622.
URS ID: URS.40.1500.
Requirement: User Interface: The system shall allow users to configure response limits for individual surveys.
FRS ID: B.3.40.1500.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure response limits for individual surveys.

Functional Design Description: REDCap allows users to specify a maximum number of survey responses and determine whether the limit includes completed responses only or both partial and completed responses. Users can configure the message displayed when the response limit is reached.
    As a REDCap end user
    I want to see the survey response limits work as expected.

    Scenario: B.3.40.1500.100 Reaching one survey's response limit leaves another survey open
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1500.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Set different limits for two surveys in the same project
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "Response Limit (optional)"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I enter "2" into the input field labeled "Response Limit (optional)"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The public Text Validation survey accepts its first response
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        Then I should see "Phone Number"
        When I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

        ##VERIFY: A new respondent cannot start a second response
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        Then I should see "Thank you for your interest; however, the survey is closed because the maximum number of responses has been reached."
        And I should NOT see a button labeled "Submit"

        ##VERIFY: Data Types still accepts a response after Text Validation closes
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

    Scenario: B.3.40.1500.200 Clearing the response limit allows submissions beyond the previous limit
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1500.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "Response Limit (optional)"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        
        ##VERIFY: The public Text Validation survey accepts its first response
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        Then I should see "Phone Number"
        When I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

        ##VERIFY: A new respondent cannot start a second response
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        Then I should see "Thank you for your interest; however, the survey is closed because the maximum number of responses has been reached."
        And I should NOT see a button labeled "Submit"
        
        #FUNCTIONAL_REQUIREMENT
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        And I clear the field labeled "Response Limit (optional)"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

    Scenario: B.3.40.1500.300 A partial response does not use a completed-only response limit
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1500.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "Response Limit (optional)"
        And I select "completed responses only (exclude partials)" on the dropdown field labeled "Will include"
        And I select "Yes" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        And I clear field and enter "Partial response" into the data entry form field labeled "Name"
        And I click on the button labeled "Save & Return Later"
        And I click on the button labeled "Close"
        Then I should see "Your survey responses were saved!"

        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        Then I should see "Thank you for your interest; however, the survey is closed because the maximum number of responses has been reached."
        And I should NOT see a button labeled "Submit"

    Scenario: B.3.40.1500.400 One completed response and one partial response reach a limit of two
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1500.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "2" into the input field labeled "Response Limit (optional)"
        And I select "partial and completed responses" on the dropdown field labeled "Will include"
        And I select "Yes" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        And I clear field and enter "Partial response" into the data entry form field labeled "Name"
        And I click on the button labeled "Save & Return Later"
        And I click on the button labeled "Close"
        Then I should see "Your survey responses were saved!"
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        Then I should see "Thank you for your interest; however, the survey is closed because the maximum number of responses has been reached."
        And I should NOT see a button labeled "Submit"

    Scenario: B.3.40.1500.500 A respondent sees the custom message instead of the default when the survey is full
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1500.500" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I enter "1" into the input field labeled "Response Limit (optional)"
        And I clear field and enter "Enrollment is full for this survey." into the textarea field labeled "Custom text to display to respondent on survey when limit is reached:"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        #FUNCTIONAL_REQUIREMENT
        When I click on the link labeled "Survey Distribution Tools"
        And I click on the button labeled "Open public survey"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I return to the REDCap page I opened the survey from
        And I click on the button labeled "Open public survey"
        Then I should see "Enrollment is full for this survey."
        And I should NOT see "Thank you for your interest; however, the survey is closed because the maximum number of responses has been reached."
        And I should NOT see a button labeled "Submit"
#END
