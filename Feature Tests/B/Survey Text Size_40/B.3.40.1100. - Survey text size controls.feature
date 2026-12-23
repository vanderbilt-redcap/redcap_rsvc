Feature: B.3.40.1100. User Interface: The system shall allow users to configure whether respondents can adjust the displayed text size on individual surveys.

  As a REDCap end user
  I want to configure whether respondents can adjust the displayed text size on each survey
  So that I can control the survey experience for respondents.

  Scenario: B.3.40.1100.100 Text size controls are available by default on individual surveys
  #SETUP
    Given I login to REDCap with the user "Test_Admin"
    And I create a new project named "B.3.40.1100.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

  ##SETUP Enable a second survey using the default survey settings
    When I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    Then I should see the dropdown field labeled "Display the font resize options at the top of the survey page" with the option "Yes" selected
    When I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Text size controls on the first survey
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Survey" instrument on event "Event Three" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see a button labeled "Click to increase font size"
    And I should see a button labeled "Click to decrease font size"
    When I click on the button labeled "Click to increase font size"
    And I wait for 1 second
    When I click on the button labeled "Click to decrease font size"
    When I return to the REDCap page I opened the survey from

  ##VERIFY Text size controls on the second survey
    And I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see a button labeled "Click to increase font size"
    And I should see a button labeled "Click to decrease font size"
    When I click on the button labeled "Click to increase font size"
    And I wait for 1 second
    When I click on the button labeled "Click to decrease font size"
    When I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1100.200 Disabling text size controls on one survey does not affect another survey
  #FUNCTIONAL REQUIREMENT
  ##ACTION Disable text size controls on the first survey only
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Survey"
    And I select "No" on the dropdown field labeled "Display the font resize options at the top of the survey page"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Text size controls are not displayed on the first survey
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Survey" instrument on event "Event Three" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should NOT see a button labeled "Click to increase font size"
    And I should NOT see a button labeled "Click to decrease font size"
    When I return to the REDCap page I opened the survey from

  ##VERIFY Text size controls remain displayed on the second survey
     And I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see a button labeled "Click to increase font size"
    And I should see a button labeled "Click to decrease font size"
    When I click on the button labeled "Click to increase font size"
    And I wait for 1 second
    When I click on the button labeled "Click to decrease font size"
    When I return to the REDCap page I opened the survey from

  Scenario: B.3.40.1100.300 Re-enabling text size controls on an individual survey
  #FUNCTIONAL REQUIREMENT
  ##ACTION Enable text size controls on the first survey again
    When I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Survey"
    And I select "Yes" on the dropdown field labeled "Display the font resize options at the top of the survey page"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Text size controls are displayed on the first survey again
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Survey" instrument on event "Event Three" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Please complete the survey below"
    And I should see a button labeled "Click to increase font size"
    And I should see a button labeled "Click to decrease font size"

  ##VERIFY Respondent can increase and decrease the text size on the first survey again
    # When I note the displayed text size of the survey title
    And I wait for 1 second
    And I click on the button labeled "Click to increase font size"
    When I click on the button labeled "Click to decrease font size"

# #END
