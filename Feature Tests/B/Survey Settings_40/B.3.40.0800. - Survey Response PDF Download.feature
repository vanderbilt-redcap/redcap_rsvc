Feature: B.3.40.0800. - User Interface: The system shall allow users to configure whether respondents can download a PDF of their survey responses upon completion.

For details, see Change Log Record 622.
URS ID: URS.40.0800.
Requirement: User Interface: The system shall allow users to configure whether respondents can download a PDF of their survey responses upon completion.

FRS ID: B.3.40.0800.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure whether respondents can download a PDF of their survey responses upon completion.
Functional Design Description: REDCap provides an option to download completed responses, subject to completion settings. Fields designated for exclusion are excluded.
Manual Test Record: VCMS Record 889

Test Scenarios: Enable and disable respondent PDF downloads; verify download availability upon survey completion; verify PDF content; verify field exclusion using @HIDDEN-PDF; verify restrictions associated with automatic survey continuation and Survey Queue.
    As a REDCap end user
    I want to configure whether survey respondents can download a PDF of their responses
    So that respondents can retain a copy of their completed survey

    Scenario: B.3.40.0800.100 Enable respondent PDF downloads after survey completion
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable respondent PDF downloads for the survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Yes" on the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: A respondent can download the completed response
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I enter "Download enabled" into the input field labeled "Name"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        #Download the PDF of the completed survey response
        When I click on the button labeled "Download"
        Then I should see the following values in the last file downloaded
            | Download enabled |
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"

    Scenario: B.3.40.0800.200 Disable respondent PDF downloads
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Leave respondent PDF downloads disabled
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I should see the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?" with the option "No" selected
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The setting is off and no PDF download is offered on completion
        When I click on the button labeled "Survey settings" in the row labeled "Data Types"
        And I select "No" on the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        And I should NOT see a link labeled "Download"
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"
        
    Scenario: B.3.40.0800.300 Verify the downloaded PDF contains submitted responses
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable PDF downloads and submit a recognizable response
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Yes" on the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I enter "PDF included response" into the input field labeled "Name"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

        #VERIFY: Download the PDF of the completed survey response and ensure it includes the completed survey's question and response
        #Download the PDF of the completed survey response
        When I click on the button labeled "Download"
        Then I should see the following values in the last file downloaded
            | PDF included response |
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"

    Scenario: B.3.40.0800.400 Exclude fields annotated with @HIDDEN-PDF
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##SETUP: Annotate the field that must not appear in the respondent's PDF
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Edit image for the field named "Name"
        And I click on the textarea labeled "Action Tags"
        And I enter "@HIDDEN-PDF" in the textarea field labeled "Edit"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see "@HIDDEN-PDF"

        ##ACTION: Enable PDF downloads and submit values for visible and excluded fields
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Yes" on the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I enter "Hidden from PDF" into the input field labeled "Name"
        And I enter "Visible in PDF" into the input field labeled "Text box"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."

        #VERIFY: Download the PDF of the completed survey response and ensure it includes the completed survey's question and response
        #Download the PDF of the completed survey response
        When I click on the button labeled "Download"
        Then I should see the following values in the last file downloaded
            | Visible in PDF |
        And I should NOT see the following values in the last file downloaded
            | Hidden from PDF |
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"

    Scenario: B.3.40.0800.500 PDF downloads are unavailable when a survey automatically continues
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.500" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure automatic continuation to another survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I check the checkbox labeled "Auto-continue to the next survey?"
        And I select "Yes" on the dropdown field labeled "Allow participants to download a PDF of their responses at end of survey?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Respondent PDF downloads are unavailable with automatic continuation enabled
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I enter "PDF included response" into the input field labeled "Name"
        And I click on the button labeled "Submit"
        Then I should NOT see "Thank you for taking the survey."
        And I should see "Consent"
        And I should see "Please complete the survey below."
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"

    Scenario: B.3.40.0800.600 PDF downloads are unavailable when the survey uses the Survey Queue
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0800.600" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable the Survey Queue and configure an active survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey Queue"
        And I wait for 2 seconds
        And I click on the link labeled "Edit Survey Queue"
        And I click on the button labeled "Activate"
        And I click on the checkbox labeled "When the following survey is completed:"
        And I select "Consent" on the dropdown field labeled "When the following survey is completed:"
        And I click on the button labeled "Save"
        Then I should see "Your settings that you defined for the Survey Queue have now been saved."
        And I click on the button labeled "Close"

        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Respondent PDF downloads are unavailable for a survey in the Survey Queue
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I enter "PDF included response" into the input field labeled "Name"
        And I click on the button labeled "Submit"
        Then I should NOT see "Thank you for taking the survey."
        And I should see "Consent"
        And I should NOT see "Download"
        And I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        Then I should see "New Project"
#END
