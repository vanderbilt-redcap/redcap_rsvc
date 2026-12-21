Feature: B.6.7.2600. User Interface: The system shall support an automatically generated codebook that shows, for each field, the variable name, field label, field note, field type, validation, choices, calculation, branching logic, action tags, identifier and required status, and that updates when fields are modified or deleted.
    As a REDCap end user
    I want to see that Codebook is functioning as expected

    Scenario: B.6.7.2600.100 Codebook shows field attributes and reflects field changes
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.6.7.2600.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##VERIFY_CODEBOOK: Field types, validation, choices, calculation, action tags, identifier and required
        When I click on the link labeled "Codebook"
        Then I should see a table header and rows containing the following values in the codebook table:
            | Variable / Field Name      | Field Label                     | Field Attributes                                |
            | [email]                    | Email                           | text (email) Field Annotation: @DEFAULT         |
            | [multiple_dropdown_manual] | Multiple Choice Dropdown Manual | dropdown                                        |
            | [multiple_dropdown_manual] | Multiple Choice Dropdown Manual | 5 DDChoice5                                     |
            | [multiple_dropdown_manual] | Multiple Choice Dropdown Manual | 7 DDChoice6                                     |
            | [multiple_dropdown_manual] | Multiple Choice Dropdown Manual | 6 DDChoice7                                     |
            | [radio_button_manual]      | Radio Button Manual             | radio                                           |
            | [radio_button_manual]      | Radio Button Manual             | 100 Choice100                                   |
            | [radio_button_manual]      | Radio Button Manual             | 101 Choice101                                   |
            | [checkbox]                 | Checkbox                        | checkbox                                        |
            | [checkbox]                 | Checkbox                        | 1 checkbox___1 Checkbox1                        |
            | [checkbox]                 | Checkbox                        | 2 checkbox___2 Checkbox2                        |
            | [checkbox]                 | Checkbox                        | 3 checkbox___3 Checkbox3                        |
            | [calculated_field]         | Calculated Field                | calc Calculation: 3*2                           |
            | [file_upload]              | File Upload                     | file                                            |
            | [descriptive_text_file]    | Descriptive Text with File      | descriptive                                     |
            | [required]                 | Required                        | text, Required                                  |
            | [identifier_2]             | Identifier                      | text, Identifier                                |
            | [date_dmy]                 | date DMY                        | text (date_dmy) Field Annotation: @TODAY        |

        ##ACTION: Add branching logic
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the icon labeled "Branching Logic" in the row labeled "textbox"
        And I click on "'" in the textarea field labeled "Advanced Branching Logic Syntax"
        And I wait for 1 second
        And I clear field and enter '[ptname] != ""' in the textarea field labeled "Logic Editor"
        And I click on the button labeled "Update & Close Editor"
        And I click on the button labeled "Save"
        Then I should see 'Branching logic: [ptname] != ""' within the field with variable name "textbox"

        ##ACTION: Add a field note and minimum and maximum validation
        When I click on the Edit image for the field named "date DMY"
        And I enter "must not be in the future" into the input field labeled "Field Note"
        And I enter "01-01-2006" into the input field labeled "Minimum"
        And I enter "today" into the input field labeled "Maximum"
        And I click on the button labeled "Save"
        Then I should see "must not be in the future"

        ##VERIFY_CODEBOOK: Branching logic, field note and minimum and maximum validation
        When I click on the link labeled "Codebook"
        Then I should see a table header and rows containing the following values in the codebook table:
            | Variable / Field Name                       | Field Label                        | Field Attributes                                                   |
            | [textbox] Show the field ONLY if: [ptname] != "" | Text box                      | text Field Annotation: @DEFAULT                                    |
            | [date_dmy]                                  | date DMY must not be in the future | text (date_dmy, Min: 2006-01-01, Max: today) Field Annotation: @TODAY |

        ##ACTION: Modify a field
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        And I click on the Edit image for the field named "Edit Field"
        And I enter "Edited Field" into the Field Label of the open "Edit Field" dialog box
        And I click on the button labeled "Save"
        Then I should see the field labeled "Edited Field"

        ##ACTION: Delete a field
        When I click on the Delete Field image for the field named "Text2"
        And I click on the button labeled "Delete"
        Then I should NOT see a field labeled "Text2"

        ##VERIFY_CODEBOOK: Modified field shows its new label and deleted field is removed
        When I click on the link labeled "Codebook"
        Then I should see a table header and rows containing the following values in the codebook table:
            | Variable / Field Name | Field Label  | Field Attributes |
            | [edit_field]          | Edited Field | text             |
        And I should NOT see "[text2]"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
