Feature: B.3.40.1900. - User Interface: The system shall allow users to configure whether respondents can save partial survey responses and return later to complete the survey.

    URS ID: URS.40.1900.
    FRS ID: B.3.40.1900.
    Functional Design Description: Respondents can save partial responses and resume the survey. Users can configure Return Code requirements, subject to Survey Login settings. REDCap displays a privacy warning when Return Codes are not required.

    Scenario: B.3.40.1900.100 Save with a required Return Code, then disable Save & Return Later
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1900.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        #Turning ON Save & Return Later should remove the option from the survey
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Yes" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I clear field and enter "Saved with code" into the data entry form field labeled "Name"
        And I click on the button labeled "Save & Return Later"
        Then I should see "'Return Code' needed to return"
        When I click on the button labeled "Close"
        Then I should see "Your survey responses were saved!"
        #Manual When I note the displayed survey Return Code
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "2" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see the button labeled "Submit your Return Code"
        When I enter the noted survey Return Code
        And I click on the button labeled "Submit your Return Code"
        Then I verify "Saved with code" is within the data entry form field labeled "Name"

        #Turning OFF Save & Return Later should remove the option from the survey
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        And I select "No" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "2" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see the button labeled "Submit"
        And I should NOT see the button labeled "Save & Return Later"

    Scenario: B.3.40.1900.200 Reopen a partial response without a Return Code being required
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.3.40.1900.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Yes" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        And I click on the checkbox labeled "Allow respondents to return without needing a return code"
        Then I should see "for privacy reasons it is HIGHLY recommended that you leave the option unchecked so as to enforce a return code."
        When I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I clear field and enter "Saved without code" into the data entry form field labeled "Name"
        And I click on the button labeled "Save & Return Later"
        Then I should see "Your survey responses were saved!"
        And I should NOT see "'Return Code' needed to return"

        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        Then I should see the "Partial Survey Response" icon for the "Text Validation" longitudinal instrument on event "Event 1" for record "1"
        When I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I verify "Saved without code" is within the data entry form field labeled "Name"
        When I clear field and enter "resumed@example.org" into the data entry form field labeled "Email"
        And I click on the button labeled "Submit"
        Then I should see "Thank you for taking the survey."
        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Record Status Dashboard"
        Then I should see the "Completed Survey Response" icon for the "Text Validation" longitudinal instrument on event "Event 1" for record "1"

    Scenario: B.3.40.1900.300 Survey Login replaces Return Codes when it applies to all surveys
        Given I login to REDCap with the user "Test_Admin"
        And I click on the link labeled "REDCap"
        And I create a new project named "B.3.40.1900.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Yes" on the dropdown field labeled "Allow 'Save & Return Later' option for respondents?"
        #And I click on the checkbox labeled "Allow respondents to return without needing a return code"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        #Enable and setup survey login.
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey Login"
        And I click on the checkbox labeled "Enabled"
        And I select "All surveys" on the dropdown field labeled "Apply the survey login to all surveys in project?"
        And I select 'name "Name"' on the dropdown field labeled "Login field #1"
        And I enter "Please try to enter Name again" in the textarea field labeled "Custom error message: Provide a custom error message that will be displayed on the survey login form for when the user experiences issues, such as not being able to log in successfully, so that they may contact you for help."
        And I click on the button labeled "Save"
        Then I should see "Your Survey Login settings have been successfully saved!"
        #Enter test data for survey login
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I enter "Test" in the field labeled "Name"
        And I click on the button labeled "Save & Exit Form"
        Then I should see "Record ID 1 successfully edited."
        #Open survey for record ID 1 that uses survey login and save and return later to create a return code. 
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Survey Login"
        #Verify correct login error message shows.
        When I enter "Tes" into the input field labeled "Name"
        And I click on the button labeled "Log In"
        Then I should see "Please try to enter Name again"
        #Verify successful login with correct input
        When I enter "Test" into the input field labeled "Name"
        And I click on the button labeled "Log In"
        And I click on the button labeled "Save & Return Later"
        Then I should see "Your survey responses were saved!"

        When I return to the REDCap page I opened the survey from     
        And I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Survey login session is active"
        And I should NOT see "Submit your Return Code"
#END