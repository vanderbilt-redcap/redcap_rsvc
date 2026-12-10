# Run only against a dedicated test database: RCTF may reseed it before the feature.
Feature: A.3.40.0200. Control Center: The system shall allow administrators to configure custom footer content for surveys system-wide.

  As a REDCap administrator
  I want to configure default survey footer content
  So that new projects display the configured information to survey participants.

  Scenario: A.3.40.0200.100 Configure a default survey footer for new projects
    Given I login to REDCap with the user "Test_Admin"

  #FUNCTIONAL REQUIREMENT
  ##ACTION Configure custom survey footer content
    When I click on the link labeled "Control Center"
    And I click on the link labeled "Default Project Settings"
    And I enter "Survey privacy notice" into the input field labeled "Link text (optional):"
    And I enter "This is the system default survey privacy notice." into the textarea field labeled "Custom survey footer text:"
    And I click on the button labeled "Save Changes"
    Then I should see "Your system configuration values have now been changed!"

  ##VERIFY Saved settings persist after leaving the page
    When I click on the link labeled "User Settings"
    And I click on the link labeled "Default Project Settings"
    Then I verify "Survey privacy notice" is within the input field labeled "Link text (optional):"
    And I verify "This is the system default survey privacy notice." is within the textarea field labeled "Custom survey footer text:"

  ##ACTION Create projects after setting the default
    And I create a new project named "A.3.40.0200.100_Project1" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
  ##ACTION Enable survey in first project
    Given I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"
  
  ##ACTION Enable a second instrument as a survey in Project1.
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Footer on both surveys in Project1
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Survey privacy notice"
    When I click on the link labeled "Survey privacy notice"
    Then I should see "This is the system default survey privacy notice."
    When I return to the REDCap page I opened the survey from
    And I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Survey privacy notice"
    When I click on the link labeled "Survey privacy notice"
    Then I should see "This is the system default survey privacy notice."
    When I return to the REDCap page I opened the survey from

  ##ACTION Create second project
    Given I click on the link labeled "My Projects"
    And I create a new project named "A.3.40.0200.100_Project2" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
    And I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##ACTION Enable a second instrument as a survey in Project2
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  ##VERIFY Footer in Project2
    When I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Text Validation" instrument on event "Event 1" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Survey privacy notice"
    When I click on the link labeled "Survey privacy notice"
    Then I should see "This is the system default survey privacy notice."
    When I return to the REDCap page I opened the survey from

  ##ACTION Modify the default footer for subsequently created projects
    And I click on the link labeled "Control Center"
    And I click on the link labeled "Default Project Settings"
    And I enter "This is the updated system survey privacy notice." into the textarea field labeled "Custom survey footer text:"
    And I click on the button labeled "Save Changes"
    Then I should see "Your system configuration values have now been changed!"

  ##VERIFY Updated footer in a new project
    Given I create a new project named "A.3.40.0200.100_Updated" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
    And I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Survey" instrument on event "Event Three" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should see "Survey privacy notice"
    When I click on the link labeled "Survey privacy notice"
    Then I should see "This is the updated system survey privacy notice."
    And I should NOT see "This is the system default survey privacy notice."
    When I return to the REDCap page I opened the survey from

  ##ACTION Remove the default footer
    And I click on the link labeled "Control Center"
    And I click on the link labeled "Default Project Settings"
    And I clear the field labeled "Link text (optional):"
    And I clear field and enter "" into the textarea field labeled "Custom survey footer text:"
    And I click on the button labeled "Save Changes"
    Then I should see "Your system configuration values have now been changed!"

  ##VERIFY No custom footer in a new project
    Given I create a new project named "A.3.40.0200.100_Removed" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
    And I click on the link labeled "Record Status Dashboard"
    And I locate the bubble for the "Survey" instrument on event "Event Three" for record ID "1" and click on the bubble
    And I click on the button labeled "Survey options"
    And I click on the survey option label containing "Open survey" label
    Then I should NOT see "Survey privacy notice"
    And I should NOT see "This is the system default survey privacy notice."
    And I should NOT see "This is the updated system survey privacy notice."

#END
