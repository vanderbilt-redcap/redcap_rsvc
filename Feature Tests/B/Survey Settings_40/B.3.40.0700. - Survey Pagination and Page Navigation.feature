Feature: B.3.40.0700. - User Interface: The system shall allow users to configure survey pagination and page navigation.

URS ID: URS.40.0700.
Requirement: User Interface: The system shall allow users to configure survey pagination and page navigation.
FRS ID: B.3.40.0700.
Functional Requirement Specification (FRS): User Interface: The system shall allow users to configure survey pagination and page navigation.
Functional Design Description: REDCap allows users to display survey questions on one or multiple pages, use section headers to divide pages, display page numbers, and configure Previous Page navigation.

    As a REDCap end user
    I want to configure survey pagination and page navigation
    So that respondents can navigate survey pages as intended

    Scenario: B.3.40.0700.100 Configure a single-page survey
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0700.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Configure the survey to display all questions on one page
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Single page" on the dropdown field labeled "Pagination"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The respondent sees all questions on one page
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Name"
        And I should see "Text box"
        And I should see "Text2"
        And I should see a button labeled "Submit"
        And I should NOT see a button labeled "Next Page"
        And I should NOT see a button labeled "Previous Page"

    Scenario: B.3.40.0700.200 Configure multiple pages using section headers
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0700.200" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##SETUP: Add a section header to divide the survey into pages
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Add Field input button below the field named "Name"
        And I select "Begin New Section (with optional text)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Second Page" into the Field Label of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see "Second Page"

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable pagination based on section headers
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Multiple pages (display one section per page)" on the dropdown field labeled "Pagination"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Each section is presented on its own survey page
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Name"
        And I should NOT see "Second Page"
        And I should see a button labeled "Next Page"
        When I click on the button labeled "Next Page"
        Then I should see "Second Page"
        And I should see "Previous Page"
        And I should see "Next Page"

    Scenario: B.3.40.0700.300 Configure page number visibility
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0700.300" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##SETUP: Create a second survey page
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Add Field input button below the field named "Name"
        And I select "Begin New Section (with optional text)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Second Page" into the Field Label of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see "Second Page"

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable pagination and page number display
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Multiple pages (display one section per page)" on the dropdown field labeled "Pagination"
        And I check the checkbox labeled "Display page numbers at top of survey page"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Respondents see the current page number
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Page 1 of 9"
        And I should see a button labeled "Next Page"
        When I click on the button labeled "Next Page"
        Then I should see "Page 2 of 9"
        And I should see "Second Page"

    Scenario: B.3.40.0700.400 Configure Previous Page button visibility
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0700.400" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##SETUP: Create a second survey page
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Add Field input button below the field named "Name"
        And I select "Begin New Section (with optional text)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Second Page" into the Field Label of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see "Second Page"

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Hide the Previous Page button while allowing forward navigation
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Multiple pages (display one section per page)" on the dropdown field labeled "Pagination"
        And I check the checkbox labeled "Display page numbers at top of survey page"
        And I check the checkbox labeled "Hide the 'Previous Page' button (i.e., Back button) on the survey page"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: The respondent can move forward but cannot go back
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see a button labeled "Next Page"
        And I should NOT see a button labeled "Previous Page"
        When I click on the button labeled "Next Page"
        Then I should see "Second Page"
        And I should NOT see a button labeled "Previous Page"

    Scenario: B.3.40.0700.500 Navigate forward and backward through a paginated survey
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.0700.500" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##SETUP: Create a second survey page
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Add Field input button below the field named "Name"
        And I select "Begin New Section (with optional text)" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Second Page" into the Field Label of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see "Second Page"

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Enable multiple pages and Previous Page navigation
        When I click on the link labeled "Designer"
        And I click on the button labeled "Enable" in the column labeled "Enabled as" and the row labeled "Data Types"
        And I select "Survey Active" on the dropdown field labeled "Survey Status"
        And I select "Multiple pages (display one section per page)" on the dropdown field labeled "Pagination"
        And I check the checkbox labeled "Display page numbers at top of survey page"
        And I click on the button labeled "Save Changes"
        Then I should see "Your survey settings were successfully saved!"

        ##VERIFY: Respondents can navigate forward and backward
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        And I click on the button labeled "Survey options"
        And I click on the survey option label containing "Open survey" label
        Then I should see "Name"
        And I should see "Page 1 of 9"
        And I should see a button labeled "Next Page"
        When I click on the button labeled "Next Page"
        Then I should see "Page 2 of 9"
        And I should see "Second Page"
        And I should see a button labeled "Next Page"
        And I should see a button labeled "Previous Page"
        When I click on the button labeled "Next Page"
        Then I should see "Page 3 of 9"
        And I should see a button labeled "Next Page"
        And I should see a button labeled "Previous Page"
        When I click on the button labeled "Previous Page"
        Then I should see "Page 2 of 9"
        And I should see "Second Page"
        And I should see a button labeled "Next Page"
        And I should see a button labeled "Previous Page"
#END
