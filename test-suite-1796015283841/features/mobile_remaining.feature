Feature: mobile_commands_remaining
#Runs against the "default" mobile app profile (Android Settings), the same as your mobile_commands_all suite.
#Tags: @mobile_remaining runs everything that needs nothing extra.
#      @mobile_needs_device, @mobile_needs_check and @mobile_known_issue are kept out of @mobile_remaining (see the comment on each).

@all_mobile @mobile_remaining @src_utilities @mrem_screenshot_1
Scenario: capture screenshot
  And reset app "default"
  And wait 3 secs
  And check that screen contains "Network & internet"
  And capture screenshot
  And click "Display"
  And wait 2 secs
  And capture screenshot
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_assertion @mrem_appears_1
Scenario: check that "<string>" appears [ (at least |at most ) ] <int> time [s] on screen
  And reset app "default"
  And wait 3 secs
  And check that screen contains "Network & internet"
  And check that "Network & internet" appears 1 time on screen
  And check that "Network & internet" appears at least 1 time on screen
  And check that "Network & internet" appears at most 2 times on screen
  And check that "Network & internet" appears 1 time on screen and save it as "networkCount"
  And print value of "networkCount"

@all_mobile @mobile_remaining @src_assertion @mrem_following_1
Scenario: check that screen (contains|does not contain) following
  And reset app "default"
  And wait 3 secs
  And check that screen contains following
    | Network & internet |
    | Connected devices |
  And check that screen does not contain following
    | Basketball |
    | Golf |
  And check that screen contains following and continue
    | Network & internet |
    | Connected devices |

@all_mobile @mobile_remaining @src_read @mrem_read_id_1
Scenario: read value from the element with id as "<string>" [ or "<string>" ] [ at index <int> ]
#android:id/title is the usual id of each row title in Android Settings
  And reset app "default"
  And wait 3 secs
  And read value from the element with id as "android:id/title" and save it as "firstTitle"
  And print value of "firstTitle"
  And read value from the element with id as "android:id/title" at index 2 and save it as "secondTitle"
  And print value of "secondTitle"
  And read value from the element with id as "no_such_id_12345" or "android:id/title" and save it as "fallbackTitle"
  And print value of "fallbackTitle"
  And check that variable {fallbackTitle} is equals to "{firstTitle}" and continue

@all_mobile @mobile_remaining @src_type @mrem_type_into_1
Scenario: type "<string>" into [ the <ordinal> ] "<string>", then clear text
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And capture screenshot
  And type "zqxkw" into "Search settings"
  And wait 2 secs
  And check that screen contains "zqxkw"
#clear text clears the field that has focus
  And clear text
  And wait 2 secs
  And check that screen does not contain "zqxkw"
  And type "qjvxz" into the 1st "Search settings" with exact phrase
  And wait 2 secs
  And check that screen contains "qjvxz"
  And clear text
  And hide keyboard
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_assertion @mrem_radio_1
Scenario: check that radio button "<string>" is (selected|not selected)
#Picks 2 minutes, reopens Screen timeout and checks the radio buttons
  And reset app "default"
  And wait 3 secs
  And click "Display"
  And wait 2 secs
  And scroll down until screen contains "Screen timeout"
  And click "Screen timeout" with exact phrase
  And wait 2 secs
  And capture screenshot
  And click "2 minutes" with exact phrase
  And wait 2 secs
  And click "Screen timeout" with exact phrase
  And wait 2 secs
  And check that radio button "2 minutes" is selected
  And check that radio button "1 minute" is not selected
  And check that radio button "2 minutes" is selected with exact phrase
  And check that radio button "30 seconds" is not selected with exact phrase
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_assertion @mrem_checkbox_1
Scenario: check that checkbox "<string>" is (checked|unchecked) on a switch
#Dark theme is an on/off switch. Expects the device to start in light mode, turns it on, then off again.
  And reset app "default"
  And wait 3 secs
  And click "Display"
  And wait 2 secs
  And check that screen contains "Dark theme"
  And check that checkbox "Dark theme" is unchecked
  And click "Dark theme" with exact phrase
  And wait 2 secs
  And check that checkbox "Dark theme" is checked
  And check that checkbox "Dark theme" is checked with exact phrase
  And click "Dark theme" with exact phrase
  And wait 2 secs
  And check that checkbox "Dark theme" is unchecked with exact phrase
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_assertion @mrem_button_1
Scenario: check that button "<string>" is (enabled|disabled)
#Uses the Cancel button of the Screen timeout list. If your Android version opens it as a full page with no Cancel, this fails.
  And reset app "default"
  And wait 3 secs
  And click "Display"
  And wait 2 secs
  And scroll down until screen contains "Screen timeout"
  And click "Screen timeout" with exact phrase
  And wait 2 secs
  And check that button "Cancel" is enabled
  And check that button "Cancel" is enabled with exact phrase
  And click "Cancel"
  And wait 2 secs
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_assertion @mrem_color_link_1
Scenario: color and link checks on a native screen (saved results, so a false result does not stop the scenario)
  And reset app "default"
  And wait 3 secs
  And check that "Display" is not a link and continue
  And check that "Display" is not a link with exact phrase and continue
  And check that "Display" foreground color is "black" and save it as "displayIsBlack" and continue
  And print value of "displayIsBlack"

@all_mobile @mobile_remaining @src_layout_probe @mrem_layout_probe_1
Scenario: screenshots of the search screen, to choose labels for the field left/right/above/below steps
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And capture screenshot
  And type "dark" into "Search settings"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And capture screenshot
  And go back
  And wait 2 secs

@all_mobile @mobile_remaining @src_app_handling @mrem_apps_1
Scenario: app identity, list, launch web app, switch to app and close app from the mobile suite
  And reset app "default"
  And wait 3 secs
  And store current app identifier in variable "mobileApp"
  And print value of "mobileApp"
  And verify current app is "default"
  And list all active apps
  And launch web app "herokuapp" on "chrome" with url "https://the-internet.herokuapp.com"
  And wait 3 secs
  And check that screen contains "Welcome to the-internet"
  And verify current app is "herokuapp"
  And switch to app "default"
  And wait 2 secs
  And verify current app is "default"
  And check that screen contains "Network & internet"
  And close app "herokuapp"
  And wait 2 secs
  And verify current app is "default"

@all_mobile @mobile_remaining @src_file_operations @mrem_inject_1
Scenario: Inject File To Mobile from "<string>" to "<string>"
#Copies a file from the Mac that runs Studio onto the device
  And Inject File To Mobile from "/etc/hosts" to "/sdcard/Download/nimble_hosts.txt"
  And wait 2 secs

@all_mobile @mobile_remaining @src_no_screen @mrem_data_1
Scenario: commands that do not touch the screen, run from the mobile suite (optional)
#Files are on the Mac that runs Studio, not on the device. dbConn is the saved connection from Integrations.
  And check that "/etc/hosts" is a file
  And check that "/tmp" is a directory and continue
  And check that file "/etc/hosts" exists
  And check that file "/tmp/no_such_file_12345.txt" does not exist
  And check that file "/etc/hosts" contains "localhost"
  And check that file "/etc/hosts" has size greater than "1" bytes
  And check that file "/etc/hosts" is not empty
  And generate "Hello World" and save it as "greeting"
  And convert "greeting" to uppercase and save as "upperGreeting"
  And check that variable {upperGreeting} is equals to "HELLO WORLD" and continue
  And extract substring from "Order ABC1234 shipped" using the pattern "[A-Z]{3}[0-9]{4}" and save it as "orderCode"
  And check that variable {orderCode} is equals to "ABC1234" and continue
  And parse date "12/25/2023" from format "MM/dd/yyyy" to format "yyyy-MM-dd" and save as "parsedDate"
  And adjust 1 day to "parsedDate" and save as "plusOneDay"
  And check that variable {plusOneDay} contains "2023-12-26" and continue
  And compare date "2023-01-01" is "before" "2023-12-31" and save result as "isBefore"
  And check that variable {isBefore} is equals to "true" and continue
  And execute the query "SELECT id, username, status FROM users" using "dbConn" and save the results as "userResults"
  And check (username Equals emilys AND status Equals active) in "userResults"
  And read "username" from row 1 of "userResults" and save it as "firstUser"
  And read "username" from "userResults" and save it as "firstUserDefault"
  And read "username" from "userResults" where (status Equals archived) and save it as "archivedUser"
  And print value of "firstUser"
  And print value of "firstUserDefault"
  And print value of "archivedUser"
#dbSpare is the second saved connection, so dbConn stays open
  And execute the query "SELECT 1" using "dbSpare"
  And disconnect the database connection "dbSpare"

@all_mobile @mobile_remaining @src_no_screen @mrem_data_2
Scenario: more string and date commands from the mobile suite (optional)
  And generate "  padded text  " and save it as "padded"
  And trim whitespace from "padded" and save as "trimmed"
  And check that variable {trimmed} is equals to "padded text" and continue
  And generate "Hello World" and save it as "greeting"
  And replace "World" with "QA" in "greeting" and save as "replaced"
  And check that variable {replaced} is equals to "Hello QA" and continue
  And generate "Jane" and save it as "firstName"
  And generate "Doe" and save it as "lastName"
  And concatenate "firstName" and "lastName" and save as "fullName"
  And check that variable {fullName} is equals to "JaneDoe" and continue
  And capitalize first letter of "lastName" and save as "capName"
  And print value of "capName"
  And generate "Bearer abc-123-xyz\.txt" and save it as "tokenText"
  And get first 6 characters from "tokenText" and save as "firstSix"
  And get last 4 characters from "tokenText" and save as "lastFour"
  And check that variable {firstSix} is equals to "Bearer" and continue
  And check that variable {lastFour} is equals to ".txt" and continue
  And remove prefix "Bearer " from "tokenText" and save as "noPrefix"
  And remove "-" from "tokenText" and save as "noDash"
  And print value of "noPrefix"
  And print value of "noDash"
  And extract substring from "Hello World" starting at position 1 and ending at position 5 and save it as "subText"
  And print value of "subText"
  And generate "id=\[42\];" and save it as "bracketText"
  And extract text between "[" and "]" from "bracketText" and save as "betweenText"
  And check that variable {betweenText} is equals to "42" and continue
  And parse date "12/25/2023" from format "MM/dd/yyyy" to format "yyyy-MM-dd" and save as "parsedDate"
  And save "parsedDate" as "MM/dd/yyyy" in "usFormat"
  And check that variable {usFormat} is equals to "12/25/2023" and continue
  And get current date in format "yyyy-MM-dd" and save as "todayDate"
  And get current date time in format "yyyy-MM-dd HH:mm:ss" and save as "nowStamp"
  And print value of "todayDate"
  And print value of "nowStamp"
  And generate "2023-12-25" and save it as "baseDate"
  And get day of week from "{baseDate}" and save as "dayName"
  And check that variable {dayName} contains "MON" and continue
  And get "year" from date "{baseDate}" and save as "yearPart"
  And check that variable {yearPart} is equals to "2023" and continue
  And get start of month from "{baseDate}" and save as "monthStart"
  And get end of month from "{baseDate}" and save as "monthEnd"
  And get start of year from "{baseDate}" and save as "yearStart"
  And get end of year from "{baseDate}" and save as "yearEnd"
  And check that variable {monthStart} contains "2023-12-01" and continue
  And check that variable {monthEnd} contains "2023-12-31" and continue
  And check that variable {yearStart} contains "2023-01-01" and continue
  And check that variable {yearEnd} contains "2023-12-31" and continue
  And calculate days between "2025-07-01" and "2025-07-10" and save as "dayDiff"
  And check that variable {dayDiff} is equals to "9" and continue

@all_mobile @mobile_remaining @src_conditional_and_subroutine @mrem_flow_1
Scenario: if with a true condition, and a sub-routine, from the mobile suite (optional)
#Only a true if is used: your known error err_13 shows steps inside a false if still run
  And reset app "default"
  And wait 3 secs
  And generate "active" and save it as "status"
  And if (status Equals active)
  And generate "yes" and save it as "ifResult"
  And endif
  And check that variable {ifResult} is equals to "yes" and continue
  And create sub-routine "mobileHomeCheck" with the following steps:
    """
    And check that screen contains "Network & internet"
    """
  And execute sub-routine "mobileHomeCheck"

@all_mobile @mobile_remaining @src_assertion @mrem_page_source_1
Scenario: check that file contains "<string>" (the current screen's source)
  And reset app "default"
  And wait 3 secs
  And check that file contains "Network & internet"
  And check that file contains "Connected devices" and continue

@mobile_needs_check @src_permissions @mrem_permissions_1
Scenario: grant and revoke app permissions on the default app
#NEEDS CHECKING FIRST: this changes permissions of the app in the "default" profile (Android Settings).
#Settings is a system app, so Android may refuse ("not a changeable permission type").
#If it does, point a profile at a normal app that asks for the camera (for example the Camera or Chrome app) and run it there.
  And reset app "default"
  And wait 3 secs
  And grant app permissions "CAMERA"
  And revoke app permissions "CAMERA"
  And grant app permissions "ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION"
  And revoke app permissions "ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION"
  And grant all app permissions
  And revoke all app permissions
  And check that screen contains "Network & internet"

@mobile_needs_device @src_app_handling @mrem_launch_mobile_1
Scenario: launch mobile app "<string>" on "<string>" with device "<string>"
#NEEDS: your device name. Run "adb devices" in Terminal and replace emulator-5554 with the name it lists.
  And launch mobile app "settings2" on "android" with device "emulator-5554"
  And wait 5 secs
  And capture screenshot
  And list all active apps
  And switch to app "default"
  And wait 2 secs
  And close app "settings2"
  And wait 2 secs
  And verify current app is "default"

@mobile_needs_device @src_app_handling @mrem_launch_mobile_2
Scenario: launch mobile app "<string>" on "<string>" with capabilities
#NEEDS: your device name (from "adb devices") in place of emulator-5554.
#The reference gives no example of the capabilities table, so this uses two columns (name | value), like the headers table of compose a get request.
  And launch mobile app "settings3" on "android" with capabilities:
    | platformName | Android |
    | appium:automationName | UiAutomator2 |
    | appium:deviceName | emulator-5554 |
    | appium:appPackage | com.android.settings |
    | appium:appActivity | .Settings |
  And wait 5 secs
  And check that screen contains "Network & internet"
  And switch to app "default"
  And wait 2 secs
  And close app "settings3"
  And wait 2 secs
  And verify current app is "default"

@mobile_known_issue @src_long_press @mrem_long_press_1
Scenario: long press and tap options not tried yet (long press and tap already fail on your device)
#KNOWN ISSUE: long press "<string>" and tap near "<string>" failed with "The requested resource could not be found".
#These are the untried forms, to confirm they fail the same way.
  And reset app "default"
  And wait 3 secs
  And long press "Display" with exact phrase
  And long press the 1st "Display"
  And long press the 1st "Display" with exact phrase
  And tap near "Display" with offset x 10 and y 5
  And tap near "Display" with offset x 10 with exact phrase

@mobile_known_issue @src_assertion @mrem_either_of_1
Scenario: check that variable contains either of the following (failed on web with UnsupportedOperationException)
  And reset app "default"
  And wait 3 secs
  And read value from "Display" and save it as "itemText"
  And check that variable {itemText} contains either of the following
    | Display |
    | Sound |