Feature: B.3.40.1300. User Interface: The system shall support downloading the Survey Settings of all surveys in a project as a CSV file, and uploading a CSV file to add or modify Survey Settings, rejecting the whole upload when any value is invalid.
    As a REDCap end user
    I want to download the Survey Settings as a CSV file, and upload a CSV file to add or modify Survey Settings

    Scenario: B.3.40.1300.100 Download and upload Survey Settings (CSV)
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.3.40.1300.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #FUNCTIONAL_REQUIREMENT
        ##ACTION: Download the Survey Settings
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey Settings"
        And I click on the link labeled "Download Survey Settings (CSV)"

        ##VERIFY: The CSV holds the header and one row per survey (Survey and Consent)
        Then the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has 3 rows
        And the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has the header and rows below
            | form_name | survey_enabled | title   |
            | survey    | Y              | Survey  |
            | consent   | Y              | Consent |

        ##ACTION: Upload a CSV with an invalid value
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey Settings"
        And I click on the link labeled "Upload Survey Settings (CSV)"
        Then I should see "You may import the Survey Settings for *all* surveys in a single CSV file"
        When I upload a "csv" format file located at "import_files/B.3.40.1300_SurveySettings_Invalid.csv", by clicking the button near "Choose and upload CSV file" to browse for the file

        ##VERIFY: The upload is rejected with the invalid value listed
        Then I should see "Please review the issues listed below"
        And I should see "Invalid value for text_size: HUGE"
        # Closing the dialog reloads the Online Designer
        When I click on the button labeled "Close"
        And I wait for 2 seconds

        ##VERIFY: Nothing from the rejected file was saved
        And I click on the button labeled "Survey Settings"
        And I click on the link labeled "Download Survey Settings (CSV)"
        Then the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has 3 rows
        And the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has the header and rows below
            | form_name | survey_enabled | title   |
            | survey    | Y              | Survey  |
            | consent   | Y              | Consent |

        ##ACTION: Upload a valid CSV that modifies Survey and adds Data Types as a survey
        # Reload the Online Designer first: the download can cut off the Survey Settings drop-down's request
        When I click on the link labeled "Designer"
        And I click on the button labeled "Survey Settings"
        And I click on the link labeled "Upload Survey Settings (CSV)"
        And I upload a "csv" format file located at "import_files/B.3.40.1300_SurveySettings.csv", by clicking the button near "Choose and upload CSV file" to browse for the file

        ##VERIFY: Both instruments are listed as uploaded
        Then I should see "Survey settings were successfully uploaded!"
        And I should see "The Survey settings were successfully added or modified for the following instruments:"
        And I should see "Data Types"
        # Closing the dialog reloads the Online Designer
        When I click on the button labeled "Close"
        And I wait for 2 seconds

        ##ACTION: Download the Survey Settings again
        And I click on the button labeled "Survey Settings"
        And I click on the link labeled "Download Survey Settings (CSV)"

        ##VERIFY: Survey has the uploaded values, Data Types is now a survey, and Consent is unchanged
        Then the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has 4 rows
        And the downloaded CSV with filename "B3401300100_SurveySettings_yyyy-mm-dd_hhmm.csv" has the header and rows below
            | form_name  | survey_enabled | title                         | save_and_return |
            | data_types | Y              | B.3.40.1300 Data Types Survey | N               |
            | survey     | Y              | B.3.40.1300 Uploaded Title    | Y               |
            | consent    | Y              | Consent                       |                 |

        ##VERIFY_LOG
        When I click on the link labeled "Logging"
        Then I should see a table header and rows containing the following values in the logging table:
            | Username   | Action        | List of Data Changes OR Fields Exported |
            | test_user1 | Manage/Design | Upload settings for surveys             |
            | test_user1 | Manage/Design | Download survey settings                |

        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
