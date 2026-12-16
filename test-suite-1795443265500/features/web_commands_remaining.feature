Feature: web_commands_remaining

#One-time setup for @rem_file_at_1 and @rem_file_size_1. Run this once in Terminal on the Mac that runs Studio:
#  printf '%s' '{"status":"active","user":{"name":"emilys"}}' > /tmp/nimble_check.json
#The file is exactly 44 bytes.

@all_web @web_remaining_2 @src_slide @rem_slider_keys_1
Scenario: move the Horizontal Slider with click and arrow keys
#The slider is <input type="range"> with no id. id="range" is the <span> that shows the value, so read it to see if the slider moved.
#scroll (left|right) on "<string>" is not tested: this site has no box that scrolls sideways (checked on Large & Deep DOM and Horizontal Slider).
  And reset app "default"
  And wait 2 secs
  And click "Horizontal Slider"
  And wait 2 secs
  And check that screen contains "Set the focus on the slider"
  And read value from the element with id as "range" and save it as "sliderBefore"
  And print value of "sliderBefore"
  And click on the element to the left of "0"
  And press ARROW_RIGHT
  And press ARROW_RIGHT
  And wait 1 sec
  And capture screenshot
  And read value from the element with id as "range" and save it as "sliderValue"
  And print value of "sliderValue"
  And check that variable {sliderValue} is not equals to "0" and continue
  And go back
  And wait 2 secs

@all_web @web_remaining_2 @src_press @rem_press_keys_1
Scenario: press (ESCAPE|ESC|ARROW_UP|ARROW_DOWN|ARROW_LEFT|ARROW_RIGHT)
  And reset app "default"
  And wait 2 secs
  And click "Key Presses" with exact phrase
  And wait 2 secs
  And click on the element with id as "target"
  And press ESCAPE
  And check that screen contains "You entered: ESCAPE"
  And press ARROW_UP
  And check that screen contains "You entered: UP"
  And press ARROW_DOWN
  And check that screen contains "You entered: DOWN"
  And press ARROW_LEFT
  And check that screen contains "You entered: LEFT"
  And press ARROW_RIGHT
  And check that screen contains "You entered: RIGHT"
  And press ESC
  And check that screen contains "You entered: ESCAPE"
  And go back
  And wait 2 secs

@all_web @web_remaining_2 @src_enter @rem_enter_probe_1
Scenario: where is the email box relative to Subscribe (layout probe)
#Runs 1 and 2: enter into field on the left/right failed on "Subscribe", "Copy" and "Text to copy",
#but read value from field on the left/right of the same text passed.
#The reference says read left/right uses the page code order, while enter left/right uses where the box is on screen.
#Passed in run 3: the email box sits ABOVE the Subscribe button on screen, so there is no box to its left.
  And reset app "default"
  And wait 2 secs
  And click "Visual Differences"
  And wait 2 secs
  And capture screenshot
  And enter "jane@example.com" into field on the above of "Subscribe" with exact phrase
  And read value from the element with id as "card-email" and save it as "emailAbove"
  And print value of "emailAbove"
  And check that variable {emailAbove} is equals to "jane@example.com" and continue
  And go back
  And wait 2 secs

@all_web @web_remaining_2 @rem_fix @src_enter @rem_enter_side_page
Scenario: enter "<string>" into field on the (left|right) of "<string>" (small test page with text and boxes on one line)
#Runs 1 to 4: every left/right enter on the-internet failed with "No input field to the left/right of text".
#On that site every text box sits below its label (even Birthday/Age: the labels are a little higher than the boxes).
#This opens a tiny page made from the URL itself, where the text and the boxes are on exactly the same line:
#  Left [box a] Middle [box b] End
  And reset app "default"
  And wait 2 secs
  And launch web app "sidepage" on "chrome" with url "data:text/html,<p><span>Left</span> <input id='a'> <span>Middle</span> <input id='b'> <span>End</span></p>"
  And wait 2 secs
  And check that screen contains "Middle"
  And capture screenshot
#right of "Left" should be box a
  And enter "right of left" into field on the right of "Left" with exact phrase
  And read value from the element with id as "a" and save it as "boxA1"
  And print value of "boxA1"
  And check that variable {boxA1} is equals to "right of left" and continue
#left of "End" should be box b
  And enter "left of end" into field on the left of "End" with exact phrase
  And read value from the element with id as "b" and save it as "boxB1"
  And print value of "boxB1"
  And check that variable {boxB1} is equals to "left of end" and continue
#left and right of "Middle", with an ordinal
  And enter "left of middle" into field on the left of 1st "Middle" with exact phrase
  And read value from the element with id as "a" and save it as "boxA2"
  And print value of "boxA2"
  And check that variable {boxA2} is equals to "left of middle" and continue
  And enter "right of middle" into field on the right of 1st "Middle"
  And read value from the element with id as "b" and save it as "boxB2"
  And print value of "boxB2"
  And check that variable {boxB2} is equals to "right of middle" and continue
  And capture screenshot
  And switch to app "default"
  And wait 2 secs
  And close app "sidepage"
  And wait 2 secs
  And verify current app is "default"

@all_web @web_remaining_2 @src_hover @rem_hover_exact_1
Scenario: hover over the <ordinal> "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And hover over the 1st "Dynamic Loading" with exact phrase
  And wait 2 secs
  And capture screenshot
  And hover over the 1st "Dynamic Controls" with exact phrase
  And wait 2 secs
  And capture screenshot

@all_web @web_remaining_2 @src_file_operations @rem_file_at_1
Scenario: check that file "<string>" contains "<string>" at "<string>"
#Needs /tmp/nimble_check.json from the setup at the top of this file
  And check that file "/tmp/nimble_check.json" exists
  And check that file "/tmp/nimble_check.json" contains "active" at "$.status"
  And check that file "/tmp/nimble_check.json" contains "emilys" at "$.user.name"
  And check that file "/tmp/nimble_check.json" contains "active" at "$.status" and continue

@all_web @web_remaining_2 @src_file_operations @rem_file_size_1
Scenario: check that file "<string>" has size equals "<string>"
#Needs /tmp/nimble_check.json from the setup at the top of this file
  And check that file "/tmp/nimble_check.json" has size equals "44"
  And check that file "/tmp/nimble_check.json" has size equals "44" bytes
  And check that file "/tmp/nimble_check.json" has size equals "44" B and continue

@all_web @web_remaining_2 @src_string @rem_extract_pattern_1
Scenario: extract substring from "<string>" using the pattern "<string>" (text written in the step)
#Passed in run 2. With a plain name like "orderText" the step reads the quoted value as the text itself, so pass the text or use {braces}
#(the same happened in your earlier run: extract substring from "tokenText" starting at position 1 and ending at position 6 gave "okenT")
  And extract substring from "Order ABC1234 shipped" using the pattern "[A-Z]{3}[0-9]{4}" and save it as "orderCode"
  And print value of "orderCode"
  And check that variable {orderCode} is equals to "ABC1234" and continue
  And extract substring from "Order ABC1234 shipped" using the pattern "[0-9]+" and save it as "orderDigits"
  And print value of "orderDigits"
  And check that variable {orderDigits} is equals to "1234" and continue

@all_web @web_remaining_2 @src_string @rem_extract_pattern_2
Scenario: extract substring from "{variable}" using the pattern "<string>" (variable in braces)
  And generate "Order ABC1234 shipped" and save it as "orderText"
  And extract substring from "{orderText}" using the pattern "[A-Z]{3}[0-9]{4}" and save it as "orderCodeFromVar"
  And print value of "orderCodeFromVar"
  And check that variable {orderCodeFromVar} is equals to "ABC1234" and continue

@all_web @web_remaining_2 @src_date @rem_adjust_units_1
Scenario: adjust <int> (day|week|month|year|months|years) (to|from) "<string>"
  And parse date "12/25/2023" from format "MM/dd/yyyy" to format "yyyy-MM-dd" and save as "parsedDate"
  And adjust 1 day to "parsedDate" and save as "plusOneDay"
  And check that variable {plusOneDay} contains "2023-12-26" and continue
  And adjust 1 week from "parsedDate" and save as "minusOneWeek"
  And check that variable {minusOneWeek} contains "2023-12-18" and continue
  And adjust 1 month to "parsedDate" and save as "plusOneMonth"
  And check that variable {plusOneMonth} contains "2024-01-25" and continue
  And adjust 1 year from "parsedDate" and save as "minusOneYear"
  And check that variable {minusOneYear} contains "2022-12-25" and continue
  And adjust 2 months to "parsedDate" and save as "plusTwoMonths"
  And check that variable {plusTwoMonths} contains "2024-02-25" and continue
  And adjust 2 years from "parsedDate" and save as "minusTwoYears"
  And check that variable {minusTwoYears} contains "2021-12-25" and continue

@all_web @web_remaining_2 @src_date @rem_compare_date_1
Scenario: compare date "<string>" is "(equals|on or before|on or after)" "<string>"
  And compare date "2023-06-15" is "equals" "2023-06-15" and save result as "isEquals"
  And check that variable {isEquals} is equals to "true" and continue
  And compare date "2023-01-01" is "on or before" "2023-01-01" and save result as "sameDayOnOrBefore"
  And check that variable {sameDayOnOrBefore} is equals to "true" and continue
  And compare date "2023-01-01" is "on or before" "2023-12-31" and save result as "isOnOrBefore"
  And check that variable {isOnOrBefore} is equals to "true" and continue
  And compare date "2023-12-31" is "on or after" "2023-01-01" and save result as "isOnOrAfter"
  And check that variable {isOnOrAfter} is equals to "true" and continue
  And compare date "2023-01-01" is "on or after" "2023-12-31" and save result as "notOnOrAfter"
  And check that variable {notOnOrAfter} is equals to "false" and continue

@all_web @web_remaining_2 @dbr @rem_db_continue_1
Scenario: execute the query "<string>" using "<string>" and continue
#Needs a saved connection named dbConn in Integrations > Databases (MySQL, qa_test)
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and continue
  And execute the query "SELECT id, username, status FROM users WHERE username='emilys'" using "dbConn" and save the results as "emilyCheck"
  And check (username Equals emilys) in "emilyCheck"

@all_web @web_remaining_2 @dbr @rem_db_disconnect_1
Scenario: disconnect a connection that is already closed
#Needs a second saved connection named dbSpare in Integrations > Databases (same MySQL settings as dbConn)
#Uses dbSpare so dbConn stays open for the other scenarios
  And execute the query "SELECT 1" using "dbSpare"
  And disconnect the database connection "dbSpare"
  And disconnect the database connection "dbSpare"

@all_web @web_remaining_2 @src_app_handling @rem_multi_app_1
Scenario: launch web app, then close app
  And reset app "default"
  And wait 2 secs
  And launch web app "herokuapp" on "chrome" with url "https://the-internet.herokuapp.com"
  And wait 3 secs
  And check that screen contains "Welcome to the-internet"
  And store current app identifier in variable "launchedApp"
  And print value of "launchedApp"
  And verify current app is "herokuapp"
  And switch to app "default"
  And wait 2 secs
  And verify current app is "default"
  And check that screen contains "Welcome to the-internet"
  And close app "herokuapp"
  And wait 2 secs
  And verify current app is "default"