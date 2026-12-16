Feature: Remaining commands (download, API, switch to app)

@remaining @download_1
Scenario: download file by clicking "<string>" and save as "<string>"
#"File Download" and "some-file.txt" are the names on the standard the-internet site. These two passed in run 43.
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "File Download" with exact phrase
  And wait 2 secs
  And download file by clicking "some-file.txt" and save as "/tmp/qa_download_1.txt"
  And check that file "/tmp/qa_download_1.txt" exists
  And check that file "/tmp/qa_download_1.txt" is not empty
  And check that file "/tmp/qa_download_1.txt" has size greater than "0" bytes

@remaining @download_2
Scenario: download file by clicking the <ordinal> "<string>" and save as a variable path
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "File Download" with exact phrase
  And wait 2 secs
  And generate "/tmp/qa_download_2.txt" and save it as "savePath"
  And download file by clicking the 1st "some-file.txt" and save as "{savePath}"
  And check that file "{savePath}" exists
  And check that file "{savePath}" is not empty

@remaining @api_1
Scenario: compose a get request, execute it and check the status code
  And compose a get request to "https://dummyjson.com/users/1" with headers
    | Accept | application/json |
  And execute and save the response as "userResponse"
  And check that response {userResponse} has "200" as status code
  And check that response {userResponse} has "200" as status code and continue

@remaining @api_2
Scenario: check that API response contains the whole value at a JSON path
  And compose a get request to "https://dummyjson.com/users/1" with headers
    | Accept | application/json |
  And execute and save the response as "userResponse"
  And check that API response {userResponse} contains "emilys" at "$.username"

@remaining @api_3
Scenario: extract value from API response and save it
  And compose a get request to "https://dummyjson.com/users/1" with headers
    | Accept | application/json |
  And execute and save the response as "userResponse"
  And extract value from API response {userResponse} at "$.username" and save it as "apiUsername"
  And print value of "apiUsername"
  And check that variable {apiUsername} is equals to "emilys"

@remaining @api_4
Scenario: use a variable inside the request URL
  And generate "1" and save it as "userId"
  And compose a get request to "https://dummyjson.com/users/{userId}" with headers
    | Accept | application/json |
  And execute and save the response as "userResponse"
  And check that response {userResponse} has "200" as status code

@remaining @switch_app_1
Scenario: switch to app "<string>"
  And switch to app "default"
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@remaining @invoke_1
Scenario: invoke api "<string>" from collection "<string>"
#LoginAPI is saved in the Auth collection: POST https://dummyjson.com/auth/login
  And invoke api "LoginAPI" from collection "Auth"

@remaining @invoke_2
Scenario: invoke collection "<string>"
  And invoke collection "Auth"