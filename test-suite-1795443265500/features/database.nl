Feature: Database commands - using saved connection dbConn

@dbr @dbr_1
Scenario: execute the query, check query result
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And check (username Equals emilys) in "userResults"
  And check (username Equals emilys AND status Equals active) in "userResults"

@dbr @dbr_2
Scenario: query with a variable placeholder
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And generate "3" and save it as "userId"
  And execute the query "SELECT id, username, status FROM users WHERE id='{userId}'" using "dbConn" and save the results as "oneUser"
  And check (status Equals archived) in "oneUser" and continue
  And read "username" from row 1 of "oneUser" and save it as "dbUsername"
  And print value of "dbUsername"

@dbr_known_issue @dbr_3
Scenario: inline connect, disconnect twice
#Expected to FAIL: the connect step passes but execute only sees connections loaded at startup (saved in Integrations / config/databases.yml), so "dbInline" is never available. Not tagged @dbr so it doesn't break @dbr runs.
  And connect to the database "MySQL" using the following credentials and save it as "dbInline"
    | host=localhost;port=3306;database=qa_test;username=root;password=qapass |
  And execute the query "SELECT id, username, status FROM users" using "dbInline" and save the results as "inlineResults"
  And check (username Equals emilys) in "inlineResults"
  And disconnect the database connection "dbInline"
  And disconnect the database connection "dbInline"

@dbr @dbr_4
Scenario: execute without saving results, and with and continue
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT 1" using "dbConn"
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "allUsers" and continue
  And check (id GreaterThan 0) in "allUsers"

@dbr @dbr_5
Scenario: comparison operators
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And check (status NotEquals active) in "userResults"
  And check (username Contains emil) in "userResults"
  And check (id GreaterThan 2) in "userResults"
  And check (id LessThan 4) in "userResults"

@dbr @dbr_6
Scenario: AND and OR conditions
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And check (status Equals active OR status Equals archived) in "userResults"
  And check (username Equals nobody OR username Equals emilys) in "userResults"
  And check (id Equals 3 AND status Equals archived) in "userResults"

@dbr @dbr_7
Scenario: cache variables in the query and in the check
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And generate "emilys" and save it as "expectedUser"
  And execute the query "SELECT id, username, status FROM users WHERE username='{expectedUser}'" using "dbConn" and save the results as "emilyRow"
  And check (username Equals {expectedUser}) in "emilyRow"
  And read "id" from row 1 of "emilyRow" and save it as "emilyId"
  And check (id Equals {emilyId} AND status Equals active) in "emilyRow"

@dbr @dbr_8
Scenario: read from a result set by first row, row number and condition
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And read "username" from "userResults" and save it as "firstUsername"
  And read "username" from row 2 of "userResults" and save it as "secondUsername"
  And read "username" from "userResults" where (status Equals archived) and save it as "archivedUser"
  And read "username" from "userResults" where (id Equals 3 AND status Equals archived) and save it as "user3"
  And print value of "firstUsername"
  And print value of "secondUsername"
  And print value of "archivedUser"
  And print value of "user3"

@dbr @dbr_9
Scenario: values with spaces
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT 'hello world' AS greeting" using "dbConn" and save the results as "greetingResult"
  And check (greeting Equals "hello world") in "greetingResult"

@dbr_known_issue
Scenario: documented nested-bracket form
#Expected to FAIL until CommonUtils.evaluateCondition is fixed. Not tagged @dbr so it doesn't break @dbr runs.
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And check ((username Equals emilys) AND (status Equals active)) in "userResults"