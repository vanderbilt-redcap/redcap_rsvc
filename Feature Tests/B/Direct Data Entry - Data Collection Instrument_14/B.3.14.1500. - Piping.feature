Feature: B.3.14.1500. User Interface: The system shall support piping previously collected data into the text of a data collection instrument, updating the piped text when the source value changes.
    As a REDCap end user
    I want to see that Piping is functioning as expected

    Scenario: B.3.14.1500.100 Pipe a radio field's value into a field label and a slider label
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.14.1500.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##ACTION: Add a slider whose field label and right label pipe the Radio Button Manual field
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the last button labeled "Add Field"
        And I select "Slider / Visual Analog Scale" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "How confident are you that [radio_button_manual] is correct?" into the Field Label of the open "Add New Field" dialog box
        And I enter "confidence" into the Variable Name of the open "Add New Field" dialog box
        And I enter "Not confident" into the input field labeled "Left label (bottom, if vertical):"
        And I enter "Somewhat confident" into the input field labeled "Middle label:"
        And I enter "Confident in [radio_button_manual]" into the input field labeled "Right label (top, if vertical):"
        And I click on the button labeled "Save"
        Then I should see "How confident are you that [radio_button_manual] is correct?"

        #FUNCTIONAL_REQUIREMENT
        ##VERIFY: Record 1's saved value (Choice100) is piped into both labels
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        Then I should see a field named "How confident are you that Choice100 is correct?"
        And I should see "Confident in Choice100"

        ##ACTION: Change the Radio Button Manual value on the form
        When I select the radio option "Choice101" for the field labeled "Radio Button Manual"

        ##VERIFY: The piped text follows the new value before the form is saved
        Then I should see a field named "How confident are you that Choice101 is correct?"
        And I should see "Confident in Choice101"

        ##ACTION: Change the value again and save
        When I select the radio option "Choice99" for the field labeled "Radio Button Manual"
        Then I should see a field named "How confident are you that Choice99 is correct?"
        And I should see "Confident in Choice99"
        When I click on the button labeled "Save & Exit Form"
        Then I should see "Record Home Page"

        ##VERIFY: Reopening the form pipes the saved value
        When I click on the link labeled "Record Status Dashboard"
        And I locate the bubble for the "Data Types" instrument on event "Event 1" for record ID "1" and click on the bubble
        Then I should see a field named "How confident are you that Choice99 is correct?"
        And I should see "Confident in Choice99"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
