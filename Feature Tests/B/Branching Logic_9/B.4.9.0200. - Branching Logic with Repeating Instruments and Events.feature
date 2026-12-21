Feature: B.4.9.0200. User Interface: The system shall support branching logic from data entry forms of repeating events/instruments.
    As a REDCap end user
    I want to see that branching logic referring to repeating events and repeating instruments is functioning as expected

    Scenario: B.4.9.0200.100 Branching logic with repeating events and instruments
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.4.9.0200.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##ACTION: Branching logic referring to a repeating event
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the icon labeled "Branching Logic" in the row labeled "textbox"
        And I click on "'" in the textarea field labeled "Advanced Branching Logic Syntax"
        And I wait for 1 second
        And I clear field and enter '[event_2_arm_1][name][2] != ""' in the textarea field labeled "Logic Editor"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see 'Branching logic: [event_2_arm_1][name][2] != ""' within the field with variable name "textbox"

        ##ACTION: Branching logic referring to a repeating instrument
        When I click on the icon labeled "Branching Logic" in the row labeled "text2"
        And I click on "'" in the textarea field labeled "Advanced Branching Logic Syntax"
        And I wait for 1 second
        And I clear field and enter '[event_1_arm_1][ptname][2] != ""' in the textarea field labeled "Logic Editor"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see 'Branching logic: [event_1_arm_1][ptname][2] != ""' within the field with variable name "text2"

        ##VERIFY: Record 1 has a second instance of Event 2 with a Name, but only one instance of Data Types
        # With a single instance the dashboard shows a plain bubble that opens the form directly
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        # Text2 has a value but its branching logic is false, so REDCap asks whether to erase it before hiding it
        Then I should see "ERASE THE VALUES OF FIELDS TO BE HIDDEN?"
        And I click on the button labeled "Erase"
        Then I should see "text box" in the data entry form field "Text box"
        And I should NOT see "Text2"

        ##VERIFY: Record 2 has no Event 2 data, but has a second instance of Data Types with a Name
        When I click on the link labeled "Record Status Dashboard"
        # Record 2 has two instances, so the bubble opens the instance selector
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "2" and click on the bubble
        And I click on the link in the row labeled "Instance #1"
        # Text box has a value but its branching logic is false, so REDCap asks whether to erase it before hiding it
        Then I should see "ERASE THE VALUES OF FIELDS TO BE HIDDEN?"
        And I click on the button labeled "Erase"
        Then I should NOT see "Text box"
        And I should see "text2" in the data entry form field "Text2"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
