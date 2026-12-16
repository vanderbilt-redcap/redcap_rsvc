Feature: B.3.40.1200. User Interface: The system shall allow users to configure respondent access to aggregate survey results following survey completion.

  As a REDCap end user
  I want to configure whether respondents can view aggregate survey results after completing a survey
  So that respondents see the aggregate results only when the configured thresholds are satisfied.

  Scenario: B.3.40.1200.100 Enable and disable respondent access to aggregate survey results
  #SETUP
    Given I login to REDCap with the user "Test_Admin"
    And I create a new project named "B.3.40.1200.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

  ##SETUP Enable the first instrument as a survey. Access to aggregate results is disabled by default.
    When I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    Then I should see the dropdown field labeled "Allow survey respondents to view aggregate survey results after completing the survey?" with the option "Disabled" selected
    When I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##SETUP Add a multiple choice question so that aggregate results can be displayed
    When I click on the link labeled "Text Validation"
    And I click on the last button labeled "Add Field"
    And I select "Multiple Choice - Drop-down List (Single Answer)" from the Field Type dropdown of the open "Add New Field" dialog box
    And I enter "Overall rating" into the Field Label of the open "Add New Field" dialog box
    And I enter "overall_rating" into the Variable Name of the open "Add New Field" dialog box
    And I enter "1, Excellent{enter}2, Poor" in the textarea field labeled "Choices"
    And I click on the button labeled "Save"
    Then I should see a field named "Overall rating"

  #FUNCTIONAL REQUIREMENT
  ##VERIFY Respondents cannot view results while the setting is disabled (response 1 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    And I should NOT see a button labeled "View Survey Results"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  ##ACTION Enable respondent access to aggregate results
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "Display both Graphical Plots and Descriptive Statistics" on the dropdown field labeled "Allow survey respondents to view aggregate survey results after completing the survey?"
    And I clear field and enter "1" into the input field labeled "Minimum number of responses required before participants are allowed to view aggregate data (recommended = 10)."
    And I uncheck the checkbox labeled "Do not show plots for questions lacking diversity in response values?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Respondents are offered the results once the setting is enabled (response 2 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    And I should see a button labeled "View Survey Results"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  ##ACTION Disable respondent access to aggregate results
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "Disabled" on the dropdown field labeled "Allow survey respondents to view aggregate survey results after completing the survey?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Respondents are no longer offered the results (response 3 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    And I should NOT see a button labeled "View Survey Results"
    When I click on the button labeled "Close survey"
    And I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1200.200 Respondents can view aggregate survey results following survey completion
  ##ACTION Enable respondent access to aggregate results
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I select "Display both Graphical Plots and Descriptive Statistics" on the dropdown field labeled "Allow survey respondents to view aggregate survey results after completing the survey?"
    And I clear field and enter "1" into the input field labeled "Minimum number of responses required before participants are allowed to view aggregate data (recommended = 10)."
    And I uncheck the checkbox labeled "Do not show plots for questions lacking diversity in response values?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Results are available after completing the survey (response 4 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    And I should see a button labeled "View Survey Results"

    When I click on the button labeled "View Survey Results"
    Then I should see "Displayed on this page are the aggregate results from this survey"
    And I should see "Write down your survey results code:"
    And I should see "Graphs:"
    And I should see "Statistics:"
    And I should see "Overall rating"
    And I should NOT see "Insufficient data exists for this question to be displayed."
    When I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1200.300 Results are not displayed until the minimum number of completed responses is met
  ##ACTION Require more completed responses than currently exist
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I clear field and enter "10" into the input field labeled "Minimum number of responses required before participants are allowed to view aggregate data (recommended = 10)."
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY The results are withheld (response 5 of 8, so only 5 of the required 10 responses are complete)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"
    And I should see a button labeled "View Survey Results"

    When I click on the button labeled "View Survey Results"
    Then I should see "the minimum number of completed responses for this survey has not yet been met"
    And I should NOT see "Overall rating"
    When I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1200.400 Results are suppressed for questions lacking diversity in response values
  ##ACTION Lower the minimum and enable the diversity check
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I clear field and enter "1" into the input field labeled "Minimum number of responses required before participants are allowed to view aggregate data (recommended = 10)."
    And I check the checkbox labeled "Do not show plots for questions lacking diversity in response values?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Every response so far is "Excellent", so the question's results are suppressed (response 6 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Excellent" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"

    When I click on the button labeled "View Survey Results"
    Then I should see "Overall rating"
    And I should see "Insufficient data exists for this question to be displayed."
    And I should NOT see "the minimum number of completed responses for this survey has not yet been met"
    When I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1200.500 Results are displayed when the minimum response count and diversity thresholds are satisfied
  ##ACTION Require 8 completed responses
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
    And I clear field and enter "8" into the input field labeled "Minimum number of responses required before participants are allowed to view aggregate data (recommended = 10)."
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Only 7 responses are complete after this one, so the results are still withheld (response 7 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Poor" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"

    When I click on the button labeled "View Survey Results"
    Then I should see "the minimum number of completed responses for this survey has not yet been met"
    When I return to the REDCap page I opened the survey from

  ##VERIFY The 8th completed response meets the minimum, and a second "Poor" response gives the question enough diversity (response 8 of 8)
    When I click on the link labeled "Survey Distribution Tools"
    And I click on the link labeled "Public Survey Link"
    And I click on the button labeled "Open public survey"
    Then I should see "Please complete the survey below"
    When I select "Poor" on the dropdown field labeled "Overall rating"
    And I click on the button labeled "Submit"
    Then I should see "Thank you for taking the survey"

    When I click on the button labeled "View Survey Results"
    Then I should see "Overall rating"
    And I should see "(6, 75.0%)"
    And I should see "(2, 25.0%)"
    And I should NOT see "Insufficient data exists for this question to be displayed."
    And I should NOT see "the minimum number of completed responses for this survey has not yet been met"
    When I return to the REDCap page I opened the survey from

#END
