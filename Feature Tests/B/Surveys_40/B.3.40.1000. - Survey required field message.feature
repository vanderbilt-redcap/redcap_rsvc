Feature: B.3.40.1000. User Interface: The system shall allow users to configure the visibility of the required-field message displayed on individual surveys.

  As a REDCap end user
  I want to configure the visibility of the required-field message on each survey
  So that I can control what respondents see for required fields without changing whether those fields are enforced.

  Scenario: B.3.40.1000.100 Required-field message is displayed by default and required fields are enforced
  #SETUP
    Given I login to REDCap with the user "Test_Admin"
    And I create a new project named "B.3.40.1000.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

  ##SETUP Enable a survey using the default survey settings
    When I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    Then I should see the dropdown field labeled "For 'Required' fields, display the red 'must provide value' text on the survey page?" with the option "Yes" selected
    When I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##SETUP Add a required field to the survey
    When I click on the link labeled "Text Validation"
    And I click on the last button labeled "Add Field"
    And I select "Text Box (Short Text, Number, Date/Time, ...)" from the Field Type dropdown of the open "Add New Field" dialog box
    And I enter "Participant Code" into the Field Label of the open "Add New Field" dialog box
    And I enter "participant_code" into the Variable Name of the open "Add New Field" dialog box
    And I mark the field required
    And I click on the button labeled "Save"
    Then I should see "Participant Code"

  #FUNCTIONAL REQUIREMENT
  ##VERIFY Default respondent-facing display of the required-field message
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see "Participant Code"
    And I should see "must provide value"

  ##VERIFY Required-field enforcement is in effect
    When I click on the button labeled "Submit"
    Then I should see "you did not provide a value for some fields that require a value"
    When I click on the button labeled "Okay"
    And I clear field and enter "PC-100" into the data entry form field labeled "Participant Code"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1000.200 Hiding the required-field message does not change required-field enforcement
  #FUNCTIONAL REQUIREMENT
  ##ACTION Configure the required-field message to be hidden
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "No" on the dropdown field labeled "For 'Required' fields, display the red 'must provide value' text on the survey page?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Respondent-facing display with the message hidden
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "3" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see "Participant Code"
    And I should NOT see "must provide value"

  ##VERIFY Required-field enforcement is unchanged
    When I click on the button labeled "Submit"
    Then I should see "you did not provide a value for some fields that require a value"
    When I click on the button labeled "Okay"
    And I clear field and enter "PC-200" into the data entry form field labeled "Participant Code"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1000.300 Displaying only the required-field asterisk does not change required-field enforcement
  #FUNCTIONAL REQUIREMENT
  ##ACTION Configure the required-field message to display only the red asterisk
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "Display only the red asterisk" on the dropdown field labeled "For 'Required' fields, display the red 'must provide value' text on the survey page?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Respondent-facing display with only the asterisk
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "4" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see "Participant Code"
    And I should see "*"
    And I should NOT see "must provide value"

  ##VERIFY Required-field enforcement is unchanged
    When I click on the button labeled "Submit"
    Then I should see "you did not provide a value for some fields that require a value"
    When I click on the button labeled "Okay"
    And I clear field and enter "PC-300" into the data entry form field labeled "Participant Code"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1000.400 Configuring the required-field message to be displayed again
  #FUNCTIONAL REQUIREMENT
  ##ACTION Configure the required-field message to be displayed
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "Yes" on the dropdown field labeled "For 'Required' fields, display the red 'must provide value' text on the survey page?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Respondent-facing display with the message shown
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "2" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see "Participant Code"
    And I should see "must provide value"
    When I return to the REDCap page I opened the survey from

#END
