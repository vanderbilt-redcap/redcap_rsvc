Feature: A.3.40.0100. Control Center: The system shall allow administrators to control the availability of text-to-speech functionality for surveys.

As a REDCap administrator
I want to control the availability of text-to-speech functionality for surveys
So that I can manage the availability of this functionality across the REDCap instance.

  Scenario: A.3.40.0100.100 Enable and disable text-to-speech functionality
  #SETUP 
    Given I login to REDCap with the user "Test_Admin"
    And I create a new project named "A.3.40.0100.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
  
  #FUNCTIONAL REQUIREMENT
  #Enable text-to-speech functionality in the Control Center. 
    When I click on the link labeled "Control Center"
    And I click on the link labeled "Modules/Services Configuration"
    Then I should see "Text-to-Speech"
    When I select "Enable" on the dropdown field labeled "Allow text-to-speech functionality to be enabled for surveys?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your system configuration values have now been changed!"

  #VERIFY Availability of text-to-speech in Survey Settings
    When I click on the link labeled "My Projects"
    And I click on the link labeled "A.3.40.0100.100"
    And I click on the link labeled "Designer"
    And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
    And I select "Enabled (initially Off but can be turned On by participant)" on the dropdown field labeled "Text-To-Speech functionality"
    And I click on the button labeled "Save Changes"
    Then I should see "Your survey settings were successfully saved!"

  #FUNCTIONAL REQUIREMENT
  ##ACTION Disable text-to-speech functionality in Control Center
    When I click on the link labeled "Control Center"
    And I click on the link labeled "Modules/Services Configuration"
    And I select "Disable" on the dropdown field labeled "Allow text-to-speech functionality to be enabled for surveys?"
    And I click on the button labeled "Save Changes"
    Then I should see "Your system configuration values have now been changed!"

  ##VERIFY Effect on previously configured survey
    When I click on the link labeled "My Projects"
    And I click on the link labeled "A.3.40.0100.100"
    And I click on the link labeled "Designer"
    And I click on the button labeled "Survey settings" in the row labeled "Text Validation" 
    Then I should NOT see "Text-To-Speech functionality"

#END
