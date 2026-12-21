Feature: B.2.10.0700. User Interface: The system shall provide the ability to reassign a record from one DAG to another for users with appropriate user rights.
    As a REDCap end user
    I want to see that reassigning a record from one DAG to another works as expected

    Scenario: B.2.10.0700.100 Reassign a record from one DAG to another
        #SETUP
        Given I login to REDCap with the user "Test_Admin"
        And I create a new project named "B.2.10.0700.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        #SETUP_USERS: Add Test_User1 and Test_User2 with custom rights
        When I click on the link labeled "User Rights"
        And I enter "Test_User1" into the input field labeled "Add with custom rights"
        And I click on the button labeled "Add with custom rights"
        Then I should see "Adding new user"
        And I click on the button labeled "Add user"
        When I enter "Test_User2" into the input field labeled "Add with custom rights"
        And I click on the button labeled "Add with custom rights"
        Then I should see "Adding new user"
        And I click on the button labeled "Add user"

        #SETUP_DAG_USERS: Test_User1 in TestGroup1, Test_User2 in TestGroup2
        When I click on the link labeled "DAGs"
        And I select "test_user1 (Test User1)" on the dropdown field labeled "Assign user"
        And I select "TestGroup1" on the dropdown field labeled "to"
        And I click on the button labeled "Assign"
        Then I should see a table header and rows containing the following values in a table:
            | Data Access Groups | Users in group |
            | TestGroup1         | test_user1     |
            | TestGroup2         |                |
        When I select "test_user2 (Test User2)" on the dropdown field labeled "Assign user"
        And I select "TestGroup2" on the dropdown field labeled "to"
        And I click on the button labeled "Assign"
        Then I should see a table header and rows containing the following values in a table:
            | Data Access Groups | Users in group |
            | TestGroup1         | test_user1     |
            | TestGroup2         | test_user2     |

        #SETUP_DAG_RECORDS: Records 1 and 2 in TestGroup1, record 3 in TestGroup2, record 4 unassigned
        # -- Record ID 1 - TestGroup1 --
        When I click on the link labeled "Add / Edit Records"
        And I select "1" on the dropdown field labeled "Choose an existing Record ID"
        Then I should see "Record ID 1"
        When I click on the button labeled "Choose action for record"
        And I click on the link labeled "Assign to Data Access Group"
        Then I should see "Assign record to a Data Access Group?"
        When I select "TestGroup1" on the dropdown field labeled "Assign record" on the dialog box
        And I click on the button labeled "Assign to Data Access Group"
        Then I should see "Record ID 1 was successfully assigned to a Data Access Group"

        # -- Record ID 2 - TestGroup1 --
        When I click on the link labeled "Add / Edit Records"
        And I select "2" on the dropdown field labeled "Choose an existing Record ID"
        Then I should see "Record ID 2"
        When I click on the button labeled "Choose action for record"
        And I click on the link labeled "Assign to Data Access Group"
        Then I should see "Assign record to a Data Access Group?"
        When I select "TestGroup1" on the dropdown field labeled "Assign record" on the dialog box
        And I click on the button labeled "Assign to Data Access Group"
        Then I should see "Record ID 2 was successfully assigned to a Data Access Group"

        # -- Record ID 3 - TestGroup2 --
        When I click on the link labeled "Add / Edit Records"
        And I select "3" on the dropdown field labeled "Choose an existing Record ID"
        Then I should see "Record ID 3"
        When I click on the button labeled "Choose action for record"
        And I click on the link labeled "Assign to Data Access Group"
        Then I should see "Assign record to a Data Access Group?"
        When I select "TestGroup2" on the dropdown field labeled "Assign record" on the dialog box
        And I click on the button labeled "Assign to Data Access Group"
        Then I should see "Record ID 3 was successfully assigned to a Data Access Group"

        ##VERIFY_RSD: Each DAG shows its own records
        When I click on the link labeled "Record Status Dashboard"
        And I select "TestGroup1" on the dropdown field labeled "Displaying Data Access Group"
        Then I should see a table header and rows containing the following values in the record status dashboard table:
            | Record ID |
            | 1         |
            | 2         |
        When I select "TestGroup2" on the dropdown field labeled "Displaying Data Access Group"
        Then I should see a table header and rows containing the following values in the record status dashboard table:
            | Record ID |
            | 3         |

        ##ACTION: Reassign record 2 from TestGroup1 to TestGroup2
        When I click on the link labeled "Add / Edit Records"
        And I select "2" on the dropdown field labeled "Choose an existing Record ID"
        Then I should see "Record ID 2"
        When I click on the button labeled "Choose action for record"
        And I click on the link labeled "Assign to Data Access Group (or unassign/reassign)"
        Then I should see "Assign record to a Data Access Group?"
        When I select "TestGroup2" on the dropdown field labeled "Assign record" on the dialog box
        And I click on the button labeled "Assign to Data Access Group"
        Then I should see "Record ID 2 was successfully assigned to a Data Access Group"
        And I logout

        ##VERIFY: Test_User2 (TestGroup2) now sees record 2, and cannot reassign records
        Given I login to REDCap with the user "Test_User2"
        When I click on the link labeled "My Projects"
        And I click on the link labeled "B.2.10.0700.100"
        And I click on the link labeled "Record Status Dashboard"
        Then I should see a table header and rows containing the following values in the record status dashboard table:
            | Record ID     |
            | 2  TestGroup2 |
            | 3  TestGroup2 |
        When I click on the link labeled "2"
        Then I should see "Record Home Page"
        When I click on the button labeled "Choose action for record"
        Then I should NOT see "Assign to Data Access Group (or unassign/reassign)"
        # Add / Edit Records counts only the records in the user's own DAG: records 2 and 3
        When I click on the link labeled "Add / Edit Records"
        Then I should see "In group: 2"
        # Leave the record pages before logging out: the next login lands on the same page, and since REDCap 17.5.7 a user in another DAG gets "ERROR!" on a record page
        When I click on the link labeled "My Projects"
        And I logout

        ##VERIFY: Test_User1 (TestGroup1) no longer sees record 2, and cannot reassign records
        Given I login to REDCap with the user "Test_User1"
        When I click on the link labeled "My Projects"
        And I click on the link labeled "B.2.10.0700.100"
        And I click on the link labeled "Record Status Dashboard"
        Then I should see a table header and rows containing the following values in the record status dashboard table:
            | Record ID     |
            | 1  TestGroup1 |
        When I click on the link labeled "1"
        Then I should see "Record Home Page"
        When I click on the button labeled "Choose action for record"
        Then I should NOT see "Assign to Data Access Group (or unassign/reassign)"
        # Add / Edit Records counts only the records in the user's own DAG: record 1 alone, now that record 2 has moved
        When I click on the link labeled "Add / Edit Records"
        Then I should see "In group: 1"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
