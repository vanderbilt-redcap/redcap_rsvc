Feature: C.4.18.2700. User Interface: The system shall support the ability to prevent calc/CALCTEXT fields with closed/verified data queries from being fixed by Data Quality rule H when using the Data Resolution Workflow.
    As a REDCap end user
    I want to see that calculated fields with a closed data query are not fixed by "Fix calcs now" when the setting is enabled
    I want to see that calculated fields with a closed data query are fixed by "Fix calcs now" when the setting is disabled

    Scenario: C.4.18.2700.100 Enable the Data Resolution Workflow and check the rule H setting defaults
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "C.4.18.2700.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_3.16.xml", and clicking the "Create Project" button

        ##VERIFY: The setting is only available when the Data Resolution Workflow is enabled
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional customizations"
        Then I should see a checkbox labeled "Prevent calc/CALCTEXT fields with closed/verified data queries from being fixed by DQ rule H (for Data Resolution Workflow only)" that is disabled

        ##ACTION: Enable the Data Resolution Workflow (Data Queries)
        When I select "Data Resolution Workflow" in the dropdown field labeled "Enable:"
        Then I should see a checkbox labeled "Prevent calc/CALCTEXT fields with closed/verified data queries from being fixed by DQ rule H (for Data Resolution Workflow only)" that is checked
        # Closed/verified results must stay visible, otherwise rule H shows 0 discrepancies and no "Fix calcs now" button
        When I uncheck the checkbox labeled "Hide closed/verified data queries from Data Quality results (for Data Resolution Workflow only)"
        And I click on the button labeled "Save"
        Then I should see "The Data Resolution Workflow has now been enabled!"
        And I click on the button labeled "Close"

        ##ACTION: Create record 1, which stores the calculated value 3*2 = 6
        When I click on the link labeled "Add / Edit Records"
        And I click on the button labeled "Add new record"
        And I click the bubble for the row labeled "Data Types" on the column labeled "Status"
        Then I should see "6" in the data entry form field "Calculated Field"
        When I enter "1" into the data entry form field labeled "Required Integer"
        And I click on the button labeled "Save & Exit Form"
        Then I should see "Record ID 1 successfully added."

        ##ACTION: Change the calculation so the saved value for record 1 (6) is now incorrect
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        Then I should see a field named "Calculated Field"
        When I click on the Edit image for the field named "Calculated Field"
        And I enter the equation "3*3" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see "NOTICE: Calculation was changed - Data is affected!"
        And I click on the button labeled "Close"

    Scenario: C.4.18.2700.200 Close a data query on the incorrect calculated value
        When I click on the link labeled "Data Quality"
        And I click on the button labeled "Execute" in the row labeled "Incorrect values for calculated fields"
        And I click on the link labeled "view" in the row labeled "Incorrect values for calculated fields"
        Then I should see "Rule: Incorrect values for calculated fields"
        And I should see "Discrepancies found: 1"
        And I should see 'Calculated value should be "9"'
        And I should see a button labeled "0 comments"

        ##ACTION: Open the data query from the discrepancy
        When I click on the button labeled "0 comments"
        Then I should see "Not Opened"
        When I click on the radio labeled "Open query"
        And I enter "Please check the calculated value." into the textarea field labeled "Comment"
        And I click on the button labeled "Open query"
        Then I should see "Saved!"
        And I click on the button labeled "Close"

        ##ACTION: Close the data query
        # Reload and re-execute so the comment count is re-rendered (the popup's live count update leaves it blank)
        When I click on the link labeled "Data Quality"
        And I click on the button labeled "Execute" in the row labeled "Incorrect values for calculated fields"
        And I click on the link labeled "view" in the row labeled "Incorrect values for calculated fields"
        Then I should see "Discrepancies found: 1"
        When I click on the button labeled "1 comment"
        And I click on the radio labeled "Close the query"
        And I enter "Closing the query." into the textarea field labeled "Comment"
        And I click on the button labeled "Close the query"
        Then I should see "Saved!"
        And I click on the button labeled "Close"

    Scenario: C.4.18.2700.300 Setting enabled: rule H does not fix the calculated field with a closed query
        When I click on the link labeled "Data Quality"
        And I click on the button labeled "Execute" in the row labeled "Incorrect values for calculated fields"
        And I click on the link labeled "view" in the row labeled "Incorrect values for calculated fields"
        Then I should see "Discrepancies found: 1"
        And I should see a button labeled "2 comments"
        When I click on the button labeled "Fix calcs now"
        Then I should see "Calculated values fixed!"
        And I should see "0 calculated values were successfully fixed."
        And I click on the button labeled "Close"

        ##VERIFY: The incorrect value is still saved
        When I click on the button labeled "Clear"
        And I click on the button labeled "All"
        Then I should see a table header and rows containing the following values in a table:
            | Rule # | Rule Name                              | Rule Logic  (Show discrepancy only if...) | Total Discrepancies |
            | H      | Incorrect values for calculated fields | -                                         | 1                   |

    Scenario: C.4.18.2700.400 Setting disabled: rule H fixes the calculated field with a closed query
        When I click on the link labeled "Setup"
        And I click on the button labeled "Additional customizations"
        And I uncheck the checkbox labeled "Prevent calc/CALCTEXT fields with closed/verified data queries from being fixed by DQ rule H (for Data Resolution Workflow only)"
        And I click on the button labeled "Save"

        When I click on the link labeled "Data Quality"
        And I click on the button labeled "Execute" in the row labeled "Incorrect values for calculated fields"
        And I click on the link labeled "view" in the row labeled "Incorrect values for calculated fields"
        Then I should see "Discrepancies found: 1"
        When I click on the button labeled "Fix calcs now"
        Then I should see "Calculated values fixed!"
        And I should see "1 calculated values were successfully fixed."
        And I click on the button labeled "Close"

        ##VERIFY: The value is now correct
        When I click on the button labeled "Clear"
        And I click on the button labeled "All"
        Then I should see a table header and rows containing the following values in a table:
            | Rule # | Rule Name                              | Rule Logic  (Show discrepancy only if...) | Total Discrepancies |
            | H      | Incorrect values for calculated fields | -                                         | 0                   |

        When I click on the link labeled "Add / Edit Records"
        And I select "1" on the dropdown field labeled "Choose an existing Record ID"
        And I click the bubble for the row labeled "Data Types" on the column labeled "Status"
        Then I should see "9" in the data entry form field "Calculated Field"

        ##VERIFY_LOG
        When I click on the link labeled "Logging"
        Then I should see a table header and rows containing the following values in the logging table:
            | Time / Date      | Username   | Action        | List of Data Changes OR Fields Exported |
            | mm/dd/yyyy hh:mm | test_admin | Manage/Design | Make project customizations             |
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
