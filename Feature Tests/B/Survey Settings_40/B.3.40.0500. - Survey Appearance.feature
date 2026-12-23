Feature: B.3.40.0500. - User Interface: The system shall allow users to configure the visual appearance of individual surveys.

URS ID: URS.40.0500.
Requirement: User Interface: The system shall allow users to configure the visual appearance of individual surveys.
FRS ID: B.3.40.0500.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure the visual appearance of individual surveys.
Functional Design Description: REDCap allows users to configure survey width, logo, title visibility, choice controls, text size, font, custom CSS, and theme independently for each instrument.

    As a REDCap end user
    I want to configure the visual appearance of individual surveys
    So that each survey can be presented with an appropriate appearance

    Scenario: B.3.40.0500.100 Configure and update the appearance of individual surveys
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the appearance of the first survey
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Text Validation"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "70% width of page" on the dropdown field labeled "Width of survey on page"
        And I select "Large" on the dropdown field labeled "Size of survey text"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##ACTION: Configure a different appearance for the second survey
        When I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "100% width of page" on the dropdown field labeled "Width of survey on page"
        And I select "Very large" on the dropdown field labeled "Size of survey text"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The first survey retained its own appearance settings
        When I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        Then I should see the dropdown field labeled "Width of survey on page" with the option "70% width of page" selected
        And I should see the dropdown field labeled "Size of survey text" with the option "Large" selected

        ##VERIFY: The second survey retained its separate appearance settings
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see the dropdown field labeled "Width of survey on page" with the option "100% width of page" selected
        And I should see the dropdown field labeled "Size of survey text" with the option "Very large" selected

        ##ACTION: Update the first survey's appearance
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Text Validation"
        And I select "50% width of page" on the dropdown field labeled "Width of survey on page"
        And I select "Normal" on the dropdown field labeled "Size of survey text"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Updating the first survey did not change the second survey's appearance
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        Then I should see the dropdown field labeled "Width of survey on page" with the option "100% width of page" selected
        And I should see the dropdown field labeled "Size of survey text" with the option "Very large" selected


    Scenario: B.3.40.0500.200 Verify the default survey appearance
        Given I click on the link labeled "REDCap"
        And I create a new project named "B.3.40.0500.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        Then I should see "Your new REDCap project has been created and is ready to be accessed."
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        Then I should see the dropdown field labeled "Width of survey on page" with the option "Fixed width (default)" selected
        And I should see the dropdown field labeled "Use enhanced radio buttons and checkboxes?" with the option "Standard radios and checkboxes" selected
        And I should see the dropdown field labeled "Size of survey text" with the option "Large" selected
        And I should see the dropdown field labeled "Font of survey text" with the option "Open Sans" selected
        And I should see the dropdown field labeled "Survey theme" with the option "Default" selected
        
        When I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I verify that the survey is displayed according to the "Fixed width (default)" value of the "Width of survey on page" setting 
        And I verify that the survey is displayed according to the "Standard radios and checkboxes" value of the "Use enhanced radio buttons and checkboxes?" setting
        And I verify that the survey is displayed according to the "Large" value of the "Size of survey text" setting
        And I verify that the survey is displayed according to the "Open Sans" value of the "Font of survey text" setting
        # Verify Default theme background color
        And I verify that the "background-color" css property of the "body" element has a value of "rgb(51, 51, 51)"

    Scenario: B.3.40.0500.300 Display a configured survey width
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "60% width of page" on the dropdown field labeled "Width of survey on page"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I verify that the survey is displayed according to the "60% width of page" value of the "Width of survey on page" setting 

    Scenario: B.3.40.0500.400 Display a logo and toggle the survey title
        Given I return to the REDCap page I opened the survey from
        And I click on the link labeled "REDCap"
        And I create a new project named "B.3.40.0500.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I enter "Appearance Test Survey" into the input field labeled "Survey Title"
        And I upload a "png" format file located at "import_files/File_Upload.png", by clicking the button near "Add new logo:" to browse for the file
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Appearance Test Survey"
        And I verify that the logo I just uploaded is displayed

        When I return to the REDCap page I opened the survey from
        And I click on the link labeled "Designer"
        And I click on the button labeled "Survey settings" in the row labeled "Data Types"
        And I check the checkbox labeled "Hide survey title on survey page when display logo"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should NOT see "Appearance Test Survey"
        And I verify that the logo I just uploaded is displayed
    
    Scenario: B.3.40.0500.500 Use enhanced survey choice controls
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.500" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Enhanced radios and checkboxes" on the dropdown field labeled "Use enhanced radio buttons and checkboxes?"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I verify that the survey is displayed according to the "Enhanced radios and checkboxes" value of the "Use enhanced radio buttons and checkboxes?" setting

    Scenario: B.3.40.0500.600 Display configured survey typography
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.600" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Very large" on the dropdown field labeled "Size of survey text"
        And I select "Arial" on the dropdown field labeled "Font of survey text"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        And I verify that the survey is displayed according to the "Very large" value of the "Size of survey text" setting
        And I verify that the survey is displayed according to the "Arial" value of the "Font of survey text" setting

    Scenario: B.3.40.0500.700 Apply custom CSS to the survey
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.700" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I enter "#surveyinstructions p { display: none; }" into the textarea field labeled "Custom CSS"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should NOT see "Please complete the survey below"

    Scenario: B.3.40.0500.800 Apply a survey theme
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.800" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Blue Skies" on the dropdown field labeled "Survey theme"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        # Verify Blue Skies theme background color
        And I verify that the "background-color" css property of the "body" element has a value of "rgb(207, 226, 243)"

    Scenario: B.3.40.0500.900 Combine a theme, custom CSS, and enhanced choices
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0500.900" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Blue Skies" on the dropdown field labeled "Survey theme"
        And I select "Enhanced radios and checkboxes" on the dropdown field labeled "Use enhanced radio buttons and checkboxes?"
        And I select "80% width of page" on the dropdown field labeled "Width of survey on page"
        And I enter "body { background-color: rgb(18, 52, 86); }" into the textarea field labeled "Custom CSS"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        # Verify Blue Skies theme text color
        Then I verify that the "color" css property of the "#surveyinstructions" element has a value of "rgb(11, 83, 148)"
        # Verify background color specified via Custom CSS
        And I verify that the "background-color" css property of the "body" element has a value of "rgb(18, 52, 86)"
        Then I verify that the survey is displayed according to the "Enhanced radios and checkboxes" value of the "Use enhanced radio buttons and checkboxes?" setting
        
   #END