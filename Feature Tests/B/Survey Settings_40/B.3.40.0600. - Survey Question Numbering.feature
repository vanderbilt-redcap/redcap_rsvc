Feature: B.3.40.0600. - User Interface: The system shall allow users to configure question numbering for individual surveys.

URS ID: URS.40.0600.
Requirement: User Interface: The system shall allow users to configure question numbering for individual surveys.
FRS ID: B.3.40.0600.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure question numbering for individual surveys.
Functional Design Description: REDCap allows users to choose automatic or custom question numbering for each survey. Respondents see the configured numbers on displayed questions, while branching logic determines which questions are displayed.

    As a REDCap end user
    I want to configure question numbering for individual surveys
    So that respondents see the intended question numbers for each survey

    Scenario: B.3.40.0600.100 Configure automatic question numbering
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0600.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the survey to use automatic question numbering
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Auto numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Respondents see sequential automatic question numbers
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 1 | Name     |
            | 2 | Text box |
            | 3 | Text2    |
            | 4 | radio    |    
            | 5 | Notes box |
            | 6 | Multiple Choice Dropdown Manual | 
            | 7 | Multiple Choice dropdown Auto |
            | 8 | Radio Button Auto |
            | 9 | Radio Button Manual |
            | 10 | Checkbox |
            | 11 | Calc Test |
        And I should see a button labeled "Submit"

    Scenario: B.3.40.0600.200 Configure custom question numbering
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0600.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable custom question numbering for the survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Custom numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##ACTION: Assign custom numbers to survey questions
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

        ##VERIFY: Respondents see the configured custom question numbers
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 10 | Phone Number |
            | 20 | Email        |
        And I should see a button labeled "Submit"

    Scenario: B.3.40.0600.300 Question numbering is disabled when branching logic is applied to a survey question
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0600.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable automatic numbering and add branching logic to a question
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Auto numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Data Types"
        And I click on the icon labeled "Branching Logic" in the row labeled "descriptive_text_file"
        And I click on the radio labeled "Drag-N-Drop Logic Builder"
        And I drag the field choice labeled "radio_button_manual = Choice101 (101)" to the box labeled "Show the field ONLY if..."
        And I click on the button labeled "Save"
        Then I should see "Branching logic: [radio_button_manual] = '101'" within the field with variable name "descriptive_text_file"
        
        #Validate the autonumbering is turned off when branching logic is applied to a survey question
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see "Question numbers will not display correctly if using auto numbering if some questions have branching logic employed. Question auto numbering has been automatically disabled because some of your survey questions use branching logic."

        ##VERIFY: The respondent does not see autonumbering
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should NOT see "1) Name"
        And I should NOT see "2) Text box"
        And I should NOT see "3) Text2"
        And I should see a button labeled "Submit"

    Scenario: B.3.40.0600.400 Keep question numbering configuration independent across surveys
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0600.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the first survey with custom question numbering
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Custom numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Text Validation"
        And I click on the Edit image for the field named "Phone Number"
        And I enter "10" into the input field labeled "Question Number"
        And I click on the button labeled "Save"
        And I wait for 2 seconds
        And I click on the Edit image for the field named "Email"
        And I enter "20" into the input field labeled "Question Number"
        And I click on the button labeled "Save"

        ##ACTION: Configure a second survey with automatic question numbering
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Auto numbered" on the dropdown field labeled "Question Numbering"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Each survey retains and displays its own question numbering
        When I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        Then I should see the dropdown field labeled "Question Numbering" with the option "Custom numbered" selected

        When I click on the link labeled "Designer"
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 10 | Phone Number |
            | 20 | Email        |

        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see the dropdown field labeled "Question Numbering" with the option "Auto numbered" selected

        When I click on the link labeled "Designer"
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see table rows containing the following values in a table:
            | 1 | Name     |
            | 2 | Text box |
            | 3 | Text2    |
            | 4 | radio    |    
            | 5 | Notes box |
            | 6 | Multiple Choice Dropdown Manual | 
            | 7 | Multiple Choice dropdown Auto |
            | 8 | Radio Button Auto |
            | 9 | Radio Button Manual |
            | 10 | Checkbox |
            | 11 | Calc Test |
        And I should see a button labeled "Submit"
#END
