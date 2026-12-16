@all_web
Feature: web_commands_all

@reset_1 @src_app_handling
Scenario: reset app "default" returns to the home page (run this first)
  And reset app "default"
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
  And enter "zzzz" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "No examples match."
  And reset app "default"
  And wait 2 secs
  And check that screen contains "A/B Testing"

@regression_9 @src_app_handling
Scenario: relaunch the app
  And reset app "default"
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#relaunch the app
  And relaunch the app
  And wait 3 secs
  And check that screen contains "Welcome to the-internet"
  And click "Multiple Windows"
  And wait 2 secs
  And check that screen contains "Opening a new window"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@assertions @src_assertion
Scenario: assertions that passed
#check that "<string>" is a (file|directory)[ and continue]
  And reset app "default"
  And wait 2 secs
  And check that "/etc/hosts" is a file
  And check that "/tmp" is a directory
  And check that "/Users" is a directory and continue
  And check that "/etc/hosts" is a file and continue
#check that file "<string>" (does not exist|exists)[ and continue]
  And check that file "/etc/hosts" exists
  And check that file "/Users" exists
  And check that file "/tmp/no_such_file_12345.txt" does not exist
  And check that file "/etc/hosts" exists and continue
  And check that file "/tmp/no_such_file_12345.txt" does not exist and continue
#check that file "<string>" contains "<string>" [ and continue]
  And check that file "/etc/hosts" contains "localhost"
  And check that file "/etc/hosts" contains "localhost" and continue
#check that file "<string>" has size (equals|greater than|less than) "<string>" [ (bytes|B|KB|MB|GB) ]
  And check that file "/etc/hosts" has size greater than "1"
  And check that file "/etc/hosts" has size greater than "1" bytes
  And check that file "/etc/hosts" has size greater than "1" B
  And check that file "/etc/hosts" has size less than "1" MB
  And check that file "/etc/hosts" has size less than "100" KB and continue
#check that file "<string>" is [ not ] empty [ and continue]
  And check that file "/etc/hosts" is not empty
  And check that file "/Users" is not empty
  And check that file "/etc/hosts" is not empty and continue
#check that "<string>" (foreground|background) color is "<string>" [ with exact phrase] [ and save it as "<string>" ] [ and continue]
  And check that "Elemental Selenium" foreground color is "blue"
  And check that "Elemental Selenium" foreground color is "blue" with exact phrase
  And check that "Sauce Labs" foreground color is "blue" with exact phrase and save it as "isBlue" and continue
  And print value of "isBlue"
#check that "<string>" (is a link|is not a link)[ with exact phrase] [ and continue]
  And check that "Checkboxes" is a link
  And check that "Welcome to the-internet" is not a link
  And check that "Checkboxes" is a link with exact phrase
  And check that "Welcome to the-internet" is not a link with exact phrase
  And check that "Elemental Selenium" is a link and continue
  And check that "Powered by" is not a link and continue
  And check that "Sauce Labs" is a link with exact phrase and continue
#check that variable <string> (contains|is numerically less than|is numerically greater than|is equals to|is not equals to) "<string>" [ with exact phrase] [ and continue]
  And get tab count and save it as "tabCount"
  And print value of "tabCount"
  And check that variable {tabCount} is equals to "1"
  And check that variable {tabCount} is not equals to "2"
  And check that variable {tabCount} is numerically less than "5"
  And check that variable {tabCount} is numerically greater than "0"
  And check that variable {tabCount} is not equals to "3" and continue
  And check that variable {tabCount} is numerically less than "5" with exact phrase and continue
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And read value from "Radio Buttons" and save it as "pageTitle"
  And print value of "pageTitle"
  And check that variable {pageTitle} contains "Radio"
  And check that variable {pageTitle} is equals to "Radio Buttons"
  And check that variable {pageTitle} is not equals to "Checkboxes"
  And check that variable {pageTitle} contains "Radio Buttons" with exact phrase
  And check that variable {pageTitle} is equals to "Radio Buttons" with exact phrase
  And check that variable {pageTitle} contains "Radio" and continue
  And check that variable {pageTitle} is not equals to "Checkboxes" and continue
  And check that variable {pageTitle} contains "Radio Buttons" with exact phrase and continue
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that screen (contains|does not contain) "<string>" [ with exact phrase] [ and save it as "<string>" ] [ and continue]
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Radio Buttons"
  And check that screen does not contain "Basketball"
  And check that screen contains "Favorite color" with exact phrase
  And check that screen does not contain "Basketball" with exact phrase
  And check that screen contains "Favorite sport" and continue
  And check that screen does not contain "Hockey (available)" and continue
  And check that screen contains "Favorite sport" with exact phrase and save it as "foundSport"
  And print value of "foundSport"
  And check that variable {foundSport} is equals to "true" and continue
  And check that screen does not contain "Basketball" and save it as "foundBasketball"
  And print value of "foundBasketball"
  And check that variable {foundBasketball} is equals to "false" and continue
  And check that screen contains "Favorite color" with exact phrase and save it as "foundColor" and continue
  And print value of "foundColor"
  And check that variable {foundColor} is equals to "true" and continue
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that file contains "<string>" [ and continue]
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that file contains "Favorite color"
  And check that file contains "Favorite sport" and continue
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that web table "<string>" where column <int> (contains|equals) "<string>" then column <int> (contains|equals) "<string>" [ and continue]
  And click "Sortable Data Tables" with exact phrase
  And wait 2 secs
  And check that screen contains "Data Tables"
  And check that web table "#table1" where column 1 contains "Smith" then column 2 contains "John"
  And check that web table "#table1" where column 1 equals "Bach" then column 4 equals "$51.00"
  And check that web table "#table1" where column 3 contains "jdoe" then column 4 equals "$100.00"
  And check that web table "#table1" where column 1 equals "Conway" then column 2 contains "Tim" and continue
  And check that web table ".tablesorter" where column 1 contains "Smith" then column 3 contains "jsmith@gmail.com"
  And check that web table "xpath://table[@id='table1']" where column 2 equals "Frank" then column 3 contains "fbach"
  And check that web table "Last Name" where column 1 contains "Smith" then column 2 contains "John"
  And check that web table with id as "table1" where column 1 contains "Doe" then column 5 contains "jdoe.com"
  And check that web table with class "tablesorter" where column 1 equals "Smith" then column 4 equals "$50.00"
  And check that web table with text "Last Name" where column 1 contains "Conway" then column 3 contains "tconway" and continue
  And check that web table with id as "table1" where column 1 equals "Bach" then column 2 equals "Frank" and continue
  And read value from "$100.00" and save it as "expectedDue"
  And print value of "expectedDue"
  And check that web table "#table1" where column 1 equals "Doe" then column 4 equals "{expectedDue}"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that checkbox "<string>" is (checked|unchecked)[ with exact phrase]
  And click "Large Form" with exact phrase
  And wait 2 secs
  And check that screen contains "A long form with many kinds of fields"
  And check that checkbox "I accept the terms" is unchecked
  And click "I accept the terms"
  And wait 2 secs
  And check that checkbox "I accept the terms" is checked
  And check that checkbox "I accept the terms" is checked with exact phrase
  And click "I accept the terms"
  And wait 2 secs
  And check that checkbox "I accept the terms" is unchecked with exact phrase
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that radio button "<string>" is (selected|not selected)[ with exact phrase]
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that radio button "Blue" is selected
  And check that radio button "Red" is not selected
  And check that radio button "Blue" is selected with exact phrase
  And check that radio button "Green" is not selected with exact phrase
  And click "Red" inside label
  And wait 2 secs
  And check that radio button "Red" is selected
  And check that radio button "Blue" is not selected
  And check that screen contains "Color: red, Sport: none"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that radio button "Football" is not selected
  And check that radio button "Hockey (not available)" is not selected
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that button "<string>" is (enabled|disabled)[ with exact phrase]
  And click "Dynamic Controls" with exact phrase
  And wait 2 secs
  And check that screen contains "This example demonstrates when elements"
  And check that button "Enable" is enabled
  And check that button "Remove" is enabled
  And check that button "Remove" is enabled with exact phrase
  And click "Enable" inside button with exact phrase
  And check that button "Enable" is disabled
  And wait 5 secs
  And check that button "Disable" is enabled with exact phrase
  And check that screen contains "It's enabled!"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that screen (contains|does not contain) following [ and save it as "<string>" ] [ and continue]
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains following and continue
    | Radio Buttons |
    | Favorite color |
  And check that screen contains following
    | Radio Buttons |
    | Favorite color |
    | Favorite sport |
  And check that screen does not contain following
    | Basketball |
    | Golf |
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that "<string>" appears [ (at least |at most ) ] <int> time [s] on screen
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Favorite" appears at least 1 time on screen
  And check that "Favorite" appears at most 2 times on screen
#check that "<string>" appears <int> time [s] on screen [ and save it as "<string>" ]
  And check that "Favorite" appears 2 times on screen
  And check that "Favorite" appears 2 times on screen and save it as "favoriteCount"
  And print value of "favoriteCount"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that "<string>" (foreground|background) color is "<string>" [ and save it as "<string>" ] [ and continue] (error message)
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "Your username is invalid!"
  And check that "Your username is invalid!" background color is "red"
  And check that "Your username is invalid!" foreground color is "white"
  And check that "Your username is invalid!" background color is "red" and save it as "isRed"
  And print value of "isRed"
  And check that "Your username is invalid!" foreground color is "white" and continue
  And check that "Your username is invalid!" background color is "red" and continue
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#check that "<string>" (foreground|background) color is "<string>" [ and save it as "<string>" ] [ and continue] (success message)
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And check that "You logged into a secure area!" background color is "green"
  And check that "You logged into a secure area!" background color is "green" and save it as "isGreen" and continue
  And print value of "isGreen"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@check_4 @src_assertion
Scenario: check that text appears a number of times on screen
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Favorite" appears 2 times on screen
  And go back
  And wait 2 secs

@check_5 @src_assertion
Scenario: check color with exact phrase on the error message
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "Your username is invalid!"
  And check that "Your username is invalid" background color is "red"
  And go back
  And wait 2 secs

@check_6 @src_assertion
Scenario: check that text appears 1 time with exact phrase and save it as
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Red" appears 1 time on screen with exact phrase and save it as "redCount"
  And print value of "redCount"
  And go back
  And wait 2 secs

@clear_text_1 @src_clear_text
Scenario: clear text from the field's id
  And reset app "default"
  And wait 2 secs
  And enter "zzzz" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "No examples match."
  And click on the element with id as "example-filter"
  And clear text
  And wait 2 secs
  And check that screen contains "A/B Testing"

@regression @src_click
Scenario: click
#click "<string>"
  And reset app "default"
  And wait 2 secs
  And click "A/B Testing"
  And wait 2 secs
  And check that screen contains "A/B Test"
  And go back
  And wait 2 secs
#click "<string>" with exact phrase
  And click "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown List"
  And go back
  And wait 2 secs
#click on the <ordinal> "<string>" (2nd)
  And click on the 2nd "Dynamic"
  And wait 2 secs
  And check that screen contains "Dynamic Controls"
  And go back
  And wait 2 secs
#click "<string>" inside a
  And click "Autocomplete" inside a
  And wait 2 secs
  And check that screen contains "Autocomplete"
  And go back
  And wait 2 secs
#click on the element to the right of "<string>"
  And click on the element to the right of "A/B Testing"
  And wait 2 secs
  And check that screen contains "Drag and Drop"
  And wait 2 secs
  And go back
  And wait 2 secs
#click on the element to the above of "<string>"
  And click on the element to the above of "Accessibility Issues"
  And wait 2 secs
  And check that screen contains "A/B Test"
  And go back
  And wait 2 secs
#click on the element to the below of "<string>"
  And click on the element to the below of "A/B Testing"
  And wait 2 secs
  And check that screen contains "Accessibility Issues"
  And go back
  And wait 2 secs
#click on the element to the right of <ordinal> "<string>"
  And click on the element to the right of 2nd "Dynamic"
  And wait 2 secs
  And check that screen contains "Key Presses"
  And go back
  And wait 2 secs
#click on the element to the right of <ordinal> "<string>" with exact phrase
  And click on the element to the right of 2nd "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "JavaScript Alerts"
  And go back
  And wait 2 secs
#click in web table with id as "<string>" where column <int> contains "<string>" then column <int>
  And click "Sortable Data Tables"
  And wait 2 secs
  And print debug contents of web table with id as "table1"
  And click in web table with id as "table1" where column 1 contains "Smith" then column 6
  And print debug contents of web table with id as "table1"
  And wait 3 secs
#click in web table with id as "<string>" where column <int> equals "<string>" then column <int>
  And click in web table with id as "table1" where column 1 equals "Doe" then column 6
  And wait 2 secs
#click in web table with class "<string>" where column <int> equals "<string>" then column <int>
  And click in web table with class "tablesorter" where column 4 equals "$50.00" then column 6
  And wait 2 secs
#click in web table with text "<string>" where column <int> equals "<string>" then column <int>
  And click in web table with text "Email" where column 3 equals "jdoe@hotmail.com" then column 6
  And wait 2 secs
  And go back
  And wait 2 secs

@click_1 @src_click
Scenario: click on the element to the left of "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element to the left of "Drag and Drop"
  And wait 2 secs
  And check that screen contains "A/B Test"
  And go back
  And wait 2 secs

@click_2 @src_click
Scenario: click on the element to the left of "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And click on the element to the left of "JQuery UI Menus" with exact phrase
  And wait 2 secs
  And check that screen contains "Drag and Drop"
  And go back
  And wait 2 secs

@drag_and_drop_1 @src_drag_and_drop
Scenario: drag plain
#---------- drag "<string>" and drop it on "<string>" ----------
  And reset app "default"
  And wait 2 secs
  And click "Drag and Drop" with exact phrase
  And wait 2 secs
#drag "<string>" and drop it on "<string>"
  And drag "A" and drop it on "B"
  And wait 2 secs
  And capture screenshot
  And go back
  And wait 2 secs

@drag_and_drop_2 @src_drag_and_drop
Scenario: drag exact on target
#---------- drag "<string>" and drop it on "<string>" with exact phrase ----------
  And reset app "default"
  And wait 2 secs
  And click "Drag and Drop" with exact phrase
  And wait 2 secs
#drag "<string>" and drop it on "<string>" with exact phrase
  And drag "A" and drop it on "B" with exact phrase
  And wait 2 secs
  And capture screenshot
  And go back
  And wait 2 secs

@drag_and_drop_3 @src_drag_and_drop
Scenario: drag exact on source
#---------- drag "<string>" with exact phrase and drop it on "<string>" ----------
  And reset app "default"
  And wait 2 secs
  And click "Drag and Drop" with exact phrase
  And wait 2 secs
#drag "<string>" with exact phrase and drop it on "<string>"
  And drag "A" with exact phrase and drop it on "B"
  And wait 2 secs
  And capture screenshot
  And go back
  And wait 2 secs

@drag_and_drop_4 @src_drag_and_drop
Scenario: drag exact on both
#---------- drag "<string>" with exact phrase and drop it on "<string>" with exact phrase ----------
  And reset app "default"
  And wait 2 secs
  And click "Drag and Drop" with exact phrase
  And wait 2 secs
#drag "<string>" with exact phrase and drop it on "<string>" with exact phrase
  And drag "A" with exact phrase and drop it on "B" with exact phrase
  And wait 2 secs
  And capture screenshot
  And go back
  And wait 2 secs

@regression_4 @src_enter
Scenario: enter
  And reset app "default"
  And wait 2 secs
  And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "wronguser" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "Your username is invalid!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into the <ordinal> "<string>"
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into the 1st "Username"
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into the <ordinal> "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into the 1st "Username" with exact phrase
  And enter "SuperSecretPassword!" into the 1st "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into "username" with exact phrase
  And enter "SuperSecretPassword!" into "password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" (at the current focus)
  And click "Form Authentication"
  And wait 2 secs
  And click on the element with id as "username"
  And enter "tomsmith"
  And press TAB
  And enter "SuperSecretPassword!"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the below of "<string>"
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into field on the below of "Login Page"
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the below of <ordinal> "<string>"
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into field on the below of 1st "Login Page"
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the below of "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into field on the below of "Login Page" with exact phrase
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the below of <ordinal> "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into field on the below of 1st "Login Page" with exact phrase
  And enter "SuperSecretPassword!" into "Password" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the above of "<string>"
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into field on the above of "Elemental Selenium"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the above of <ordinal> "<string>"
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into field on the above of 2nd "Login"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
#enter "<string>" into field on the above of <ordinal> "<string>" with exact phrase
  And click "Form Authentication"
  And wait 2 secs
  And enter "tomsmith" into "Username" with exact phrase
  And enter "SuperSecretPassword!" into field on the above of 2nd "Login" with exact phrase
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "You logged into a secure area!"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs

@regression_10 @src_hover
Scenario: hover
#hover over "<string>"
  And reset app "default"
  And wait 2 secs
  And hover over "A/B Testing"
  And wait 2 secs
#hover over "<string>" [ with exact phrase]
  And hover over "Autocomplete" with exact phrase
  And wait 2 secs
#hover over the <ordinal> "<string>"
  And hover over the 2nd "Dynamic"
  And wait 2 secs

@regression_8 @src_list_interactions
Scenario: list interactions
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And check that screen contains "Large Form"
#select "<string>" from list "<string>"
  And select "Germany" from list "Country"
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryPlain"
  And print value of "countryPlain"
  And check that variable {countryPlain} is equals to "de" and continue
#select "<string>" from list "<string>" with exact phrase
  And select "India" from list "Country" with exact phrase
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryExact"
  And print value of "countryExact"
  And check that variable {countryExact} is equals to "in" and continue
  And check that variable {countryExact} is not equals to "de" and continue
#select "<string>" from the <ordinal> list "<string>"
  And select "Argentina" from the 1st list "Country"
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryOrdinal"
  And print value of "countryOrdinal"
  And check that variable {countryOrdinal} is equals to "ar" and continue
#select "<string>" from the <ordinal> list "<string>" with exact phrase
  And select "United States" from the 1st list "Country" with exact phrase
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryOrdinalExact"
  And print value of "countryOrdinalExact"
  And check that variable {countryOrdinalExact} is equals to "us" and continue
#select index <int> from list "<string>" (index 1 is "Choose a country", so 3 is Germany)
  And select index 3 from list "Country"
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryIndex"
  And print value of "countryIndex"
  And check that variable {countryIndex} is equals to "de" and continue
#select index <int> from list "<string>" with exact phrase (4 is India)
  And select index 4 from list "Country" with exact phrase
  And wait 2 secs
  And read value from the element with id as "country" and save it as "countryIndexExact"
  And print value of "countryIndexExact"
  And check that variable {countryIndexExact} is equals to "in" and continue
  And check that variable {countryIndexExact} contains "in" and continue
  And go back
  And wait 2 secs

#select "<string>" from list "<string>"
  And click "Custom Dropdown"
  And wait 2 secs
  And check that screen contains "Selected: nothing"
  And select "Banana" from list "Fruit"
  And wait 2 secs
  And check that screen contains "Selected: banana"
  And go back
  And wait 2 secs
#select "<string>" from list "<string>" with exact phrase
  And click "Custom Dropdown"
  And wait 2 secs
  And check that screen contains "Selected: nothing"
  And select "Mango" from list "Fruit" with exact phrase
  And wait 2 secs
  And check that screen contains "Selected: mango"
  And go back
  And wait 2 secs
#select index <int> from list "<string>" (2 is Banana)
  And click "Custom Dropdown"
  And wait 2 secs
  And check that screen contains "Selected: nothing"
  And select index 2 from list "Fruit"
  And wait 2 secs
  And check that screen contains "Selected: banana"
  And go back
  And wait 2 secs
  And click "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown List"
#select "<string>" from list "<string>"
  And select "Option 1" from list "Dropdown List"
  And wait 2 secs
  And read value from the element with id as "dropdown" and save it as "dropdownHeading"
  And print value of "dropdownHeading"
  And check that variable {dropdownHeading} is equals to "1" and continue
  And go back
  And wait 2 secs
  And click "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown List"
#select "<string>" from list "<string>"
  And select "Option 2" from list "dropdown"
  And wait 2 secs
  And read value from the element with id as "dropdown" and save it as "dropdownId"
  And print value of "dropdownId"
  And check that variable {dropdownId} is equals to "2" and continue
  And go back
  And wait 2 secs

@list_1 @src_list_interactions
Scenario: select the first Languages option by index and confirm it on the submitted form
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And check that screen contains "Large Form"
  And select index 1 from list "Languages"
  And wait 4 secs
  And click "Submit"
  And wait 2 secs
  And check that screen contains "Form Submitted"
  And check that screen contains "large-form"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs

@list_2 @src_list_interactions
Scenario: select from the Dropdown page using the text
  And reset app "default"
  And wait 2 secs
  And click "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown List"
#select "<string>" from list "<string>"
  And select "Option 1" from list "Dropdown List"
  And wait 2 secs
  And read value from the element with id as "dropdown" and save it as "dropdownShown"
  And print value of "dropdownShown"
  And check that variable {dropdownShown} is equals to "1" and continue
  And go back
  And wait 2 secs

@regression_11 @src_navigation
Scenario: Navigation
  And reset app "default"
  And wait 2 secs
  And go to next element
  And go to next element
  And wait 2 secs

@regression_5 @src_read
Scenario: read
#read value from field on the right of "<string>" and save it as "<string>"
  And reset app "default"
  And wait 2 secs
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the right of "Text to copy" and save it as "rightPlain"
  And print value of "rightPlain"
  And check that variable {rightPlain} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the right of <ordinal> "<string>" and save it as "<string>"
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the right of 1st "Text to copy" and save it as "rightOrdinal"
  And print value of "rightOrdinal"
  And check that variable {rightOrdinal} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the right of "<string>" and save it as "<string>" with exact phrase
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the right of "Text to copy" and save it as "rightExact" with exact phrase
  And print value of "rightExact"
  And check that variable {rightExact} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the right of <ordinal> "<string>" and save it as "<string>" with exact phrase
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the right of 1st "Text to copy" and save it as "rightOrdinalExact" with exact phrase
  And print value of "rightOrdinalExact"
  And check that variable {rightOrdinalExact} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the left of "<string>" and save it as "<string>"
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the left of "Copy" and save it as "leftPlain"
  And print value of "leftPlain"
  And check that variable {leftPlain} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the left of <ordinal> "<string>" and save it as "<string>"
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the left of 1st "Copy" and save it as "leftOrdinal"
  And print value of "leftOrdinal"
  And check that variable {leftOrdinal} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
#read value from field on the left of "<string>" and save it as "<string>" with exact phrase
  And click "Visual Differences"
  And wait 2 secs
  And click on the element with id as "card-email"
  And enter "tom@example.com"
  And read value from field on the left of "Subscribe" and save it as "leftExact" with exact phrase
  And print value of "leftExact"
  And check that variable {leftExact} is equals to "tom@example.com" and continue
  And go back
  And wait 2 secs
#read value from field on the left of <ordinal> "<string>" and save it as "<string>" with exact phrase
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the left of 2nd "Copy" and save it as "leftOrdinalExact" with exact phrase
  And print value of "leftOrdinalExact"
  And check that variable {leftOrdinalExact} is equals to "Copied from the-internet" and continue
  And go back
  And wait 2 secs
  And enter "Dropdown" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown"
#read value from "<string>" and save it as "<string>"
  And read value from "Welcome to the-internet" and save it as "headingText"
  And print value of "headingText"
  And check that variable {headingText} is equals to "Welcome to the-internet" and continue
#read value from "<string>" and save it as "<string>"
  And read value from "Available Examples" and save it as "subHeadingText"
  And print value of "subHeadingText"
  And check that variable {subHeadingText} is equals to "Available Examples" and continue
#read value from "<string>" and save it as "<string>"
  And read value from "Filter examples" and save it as "filterViaLabel"
  And print value of "filterViaLabel"
  And check that variable {filterViaLabel} is equals to "Dropdown" and continue
#read value from field on the below of "<string>" and save it as "<string>"
  And read value from field on the below of "Filter examples" and save it as "belowPlain"
  And print value of "belowPlain"
  And check that variable {belowPlain} is equals to "Dropdown" and continue
#read value from field on the below of <ordinal> "<string>" and save it as "<string>"
  And read value from field on the below of 1st "Filter examples" and save it as "belowOrdinal"
  And print value of "belowOrdinal"
  And check that variable {belowOrdinal} is equals to "Dropdown" and continue
#read value from field on the below of "<string>" and save it as "<string>" with exact phrase
  And read value from field on the below of "Filter examples" and save it as "belowExact" with exact phrase
  And print value of "belowExact"
  And check that variable {belowExact} is equals to "Dropdown" and continue
#read value from field on the below of <ordinal> "<string>" and save it as "<string>" with exact phrase
  And read value from field on the below of 1st "Filter examples" and save it as "belowOrdinalExact" with exact phrase
  And print value of "belowOrdinalExact"
  And check that variable {belowOrdinalExact} is equals to "Dropdown" and continue
#read value from the element with id as "<string>" and save it as "<string>"
  And read value from the element with id as "example-filter" and save it as "idValue"
  And print value of "idValue"
  And check that variable {idValue} is equals to "Dropdown" and continue
#read value from the element with id as "<string>" at index <int> and save it as "<string>"
  And read value from the element with id as "example-filter" at index 1 and save it as "idIndexValue"
  And print value of "idIndexValue"
  And check that variable {idIndexValue} is equals to "Dropdown" and continue
  And enter "zzzz" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "No examples match."
#read value from field on the above of "<string>" and save it as "<string>"
  And read value from field on the above of "No examples match" and save it as "abovePlain"
  And print value of "abovePlain"
  And check that variable {abovePlain} is equals to "zzzz" and continue
#read value from field on the above of <ordinal> "<string>" and save it as "<string>"
  And read value from field on the above of 1st "No examples match" and save it as "aboveOrdinal"
  And print value of "aboveOrdinal"
  And check that variable {aboveOrdinal} is equals to "zzzz" and continue
#read value from field on the above of "<string>" and save it as "<string>" with exact phrase
  And read value from field on the above of "No examples match." and save it as "aboveExact" with exact phrase
  And print value of "aboveExact"
  And check that variable {aboveExact} is equals to "zzzz" and continue
#read value from field on the above of <ordinal> "<string>" and save it as "<string>" with exact phrase
  And read value from field on the above of 1st "No examples match." and save it as "aboveOrdinalExact" with exact phrase
  And print value of "aboveOrdinalExact"
  And check that variable {aboveOrdinalExact} is equals to "zzzz" and continue

@slide_1 @src_slide
Scenario: slide the "<string>" by <int> points? to the (right|left)
  And reset app "default"
  And wait 2 secs
  And wait 3 secs
  And click "Horizontal Slider"
  And wait 2 secs
  And check that screen contains "Set the focus on the slider"
  And read value from the element with id as "range" and save it as "sliderBefore"
  And print value of "sliderBefore"
#slide the "<string>" by <int> points? to the right
  And slide the "Horizontal Slider" by 50 points to the right
  And wait 2 secs
  And read value from the element with id as "range" and save it as "sliderAfterRight"
  And print value of "sliderAfterRight"
  And go back
  And wait 2 secs

@regression_12 @src_swap
Scenario: swipe (left|right) until screen contains "<string>"
  And reset app "default"
  And wait 2 secs
  And wait 3 secs
  And click "Large & Deep DOM"
  And wait 2 secs
  And check that screen contains "Large & Deep DOM"
#swipe (left|right) until screen contains "<string>" (right)
  And swipe right until screen contains "50.50"
  And wait 2 secs
  And check that screen contains "50.50"
#swipe (left|right) until screen contains "<string>" (left)
  And swipe left until screen contains "1.1"
  And wait 2 secs
  And check that screen contains "1.1"
  And swipe right until screen contains "50.50" with exact phrase
  And wait 2 secs
  And check that screen contains "50.50"
#swipe (left|right) until screen contains "<string>" with exact phrase (left)
  And swipe left until screen contains "1.1" with exact phrase
  And wait 2 secs
  And check that screen contains "1.1"
  And go back
  And wait 2 secs

@tabs @src_tabs
Scenario: tab, window and auto close steps
  And reset app "default"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Multiple Windows"
  And click "Click Here"
  And wait 2 secs
#get tab count and save it as "<string>"
  And get tab count and save it as "tabCount"
  And print value of "tabCount"
  And check that variable {tabCount} is equals to "2"
#get window count and save it as "<string>"
  And get window count and save it as "windowCount"
  And print value of "windowCount"
  And check that variable {windowCount} is equals to "2"
#switch to last opened tab
  And switch to last opened tab
  And check that screen contains "New Window"
#switch to main tab
  And switch to main tab
  And check that screen contains "Opening a new window"
#switch to the <ordinal> tab (index 1 is the main page, index 2 is the first new tab)
  And switch to the 2nd tab
  And check that screen contains "New Window"
  And switch to the 1st tab
  And check that screen contains "Opening a new window"
#switch to last opened window
  And switch to last opened window
  And check that screen contains "New Window"
#switch to the <ordinal> window (index 1 is the main page)
  And switch to the 1st window
  And check that screen contains "Opening a new window"
  And switch to the 2nd window
  And check that screen contains "New Window"
  And switch to main tab
  And enable auto close for new tabs
  And click "Elemental Selenium"
  And wait 2 secs
  And get tab count and save it as "tabCountAuto"
  And print value of "tabCountAuto"
  And check that variable {tabCountAuto} is equals to "2"
#disable auto close for new tabs
  And disable auto close for new tabs
  And click "Elemental Selenium"
  And wait 2 secs
  And get tab count and save it as "tabCountKeep"
  And print value of "tabCountKeep"
  And check that variable {tabCountKeep} is equals to "3"
  And switch to last opened tab
  And check that screen contains "Elemental Selenium"
  And switch to main tab
  And check that screen contains "Opening a new window"
  And enable auto close for new tabs
#allow domain "<string>"
  And allow domain "elementalselenium"
  And click "Elemental Selenium"
  And wait 2 secs
  And get tab count and save it as "tabCountAllowed"
  And print value of "tabCountAllowed"
  And check that variable {tabCountAllowed} is equals to "4"
  And switch to last opened tab
  And check that screen contains "Elemental Selenium"
  And switch to main tab
  And go back
  And wait 2 secs

@regression_13 @src_type
Scenario: type
  And reset app "default"
  And wait 2 secs
  And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
  And click on the element with id as "username"
#type "<string>"
  And type "tomsmith"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "typedUsername"
  And print value of "typedUsername"
  And check that variable {typedUsername} is equals to "tomsmith" and continue
  And go back
  And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
#type "<string>" into "<string>" with exact phrase (username)
  And type "tomsmith" into "Username" with exact phrase
  And wait 2 secs
#type "<string>" into "<string>" with exact phrase (password)
  And type "SuperSecretPassword!" into "Password" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "typedUsername"
  And print value of "typedUsername"
  And check that variable {typedUsername} is equals to "tomsmith" and continue
  And click "Login"
  And wait 2 secs
  And check that screen contains "Secure Area"
  And go back
  And wait 2 secs
  And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
#type "<string>" into the <ordinal> "<string>"
  And type "tomsmith" into the 1st "Username"
  And wait 2 secs
#type "<string>" into the <ordinal> "<string>" with exact phrase
  And type "SuperSecretPassword!" into the 1st "Password" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "typedUsername"
  And print value of "typedUsername"
  And check that variable {typedUsername} is equals to "tomsmith" and continue
  And click "Login"
  And wait 2 secs
  And check that screen contains "Secure Area"
  And go back

@type_1 @src_type
Scenario: type "<string>" into "<string>"
  And reset app "default"
  And wait 2 secs
  And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
#type "<string>" into "<string>" (username)
  And type "tomsmith" into "Username"
  And wait 2 secs
#type "<string>" into "<string>" (password)
  And type "SuperSecretPassword!" into "Password"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "typedUsername"
  And print value of "typedUsername"
  And check that variable {typedUsername} is equals to "tomsmith" and continue
  And click "Login"
  And wait 2 secs
  And check that screen contains "Secure Area"
  And go back

@wait_2 @src_wait
Scenario: wait for "<string>"
  And reset app "default"
  And wait 2 secs
  And click "Dynamic Loading"
  And wait 2 secs
  And click "Example 1: Element on page that is hidden"
  And wait 2 secs
  And click "Start"
#wait for "<string>"
  And wait for "Hello World!"
  And check that screen contains "Hello World!"
  And go back
  And wait 2 secs

@wait_3 @src_wait
Scenario: wait for "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And click "Dynamic Loading"
  And wait 2 secs
  And click "Example 2: Element rendered after the fact"
  And wait 2 secs
  And click "Start"
#wait for "<string>" with exact phrase
  And wait for "Hello World!" with exact phrase
  And check that screen contains "Hello World!"
  And go back
  And wait 2 secs

@web_remaining @navigation_scroll @rem_scroll_1 @src_navigation_scroll_done
Scenario: scroll down until screen contains "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And capture screenshot
#scroll (up|down) until screen contains "<string>" [ with exact phrase]
  And scroll down until screen contains "50.1" with exact phrase
  And capture screenshot
  And check that screen contains "50.1" with exact phrase
  And go back
  And wait 2 secs

@web_remaining @navigation_scroll @rem_scroll_2 @src_navigation_scroll_done
Scenario: scroll up until screen contains "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And scroll down until screen contains "50.1" with exact phrase
#scroll up until screen contains "<string>"
  And scroll up until screen contains "Large & Deep DOM"
  And capture screenshot
  And check that screen contains "Large & Deep DOM"
  And go back
  And wait 2 secs

@web_remaining @navigation_scroll @rem_scroll_probe @probe @src_navigation_scroll_done
Scenario: does check that screen contains see text that is below the visible area
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And check that screen contains "50.1" with exact phrase
  And go back
  And wait 2 secs

@web_remaining @app_and_screenshot @rem_app_1 @src_app_and_screenshot
Scenario: list all active apps, store the current app id and verify it
  And list all active apps
  And store current app identifier in variable "currentApp"
  And print value of "currentApp"
#verify current app is "<string>" with a variable (the reference shows verify current app is "{expectedApp}")
  And verify current app is "{currentApp}"

@web_remaining @app_and_screenshot @rem_screenshot_1 @src_app_and_screenshot
Scenario: capture screenshot on web
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And check that screen contains "Welcome to the-internet"
  And capture screenshot
  And click "Checkboxes" with exact phrase
  And capture screenshot
  And check that screen contains "checkbox 1"

@web_remaining @press @rem_press_1 @src_press
Scenario: press a single character, BACKSPACE and ESCAPE in the filter box
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And check that screen contains "Filter examples"
  And click on the element with id as "example-filter"
#press a / press 1 (any single character is documented)
  And press a
  And press b
  And press 1
  And read value from the element with id as "example-filter" and save it as "typedKeys"
  And print value of "typedKeys"
  And check that variable {typedKeys} is equals to "ab1" and continue
#press BACKSPACE
  And press BACKSPACE
  And read value from the element with id as "example-filter" and save it as "afterBackspace"
  And print value of "afterBackspace"
  And check that variable {afterBackspace} is equals to "ab" and continue
#press @ (any special character is documented)
  And press @
  And read value from the element with id as "example-filter" and save it as "afterAt"
  And print value of "afterAt"
  And check that variable {afterAt} is equals to "ab@" and continue
#press SPACE (a trailing space cannot be seen or compared reliably, so a letter is pressed after it)
  And press SPACE
  And press z
  And read value from the element with id as "example-filter" and save it as "afterSpace"
  And print value of "afterSpace"
  And check that variable {afterSpace} is equals to "ab@ z" and continue

@web_remaining @press @rem_press_2 @src_press
Scenario: press modifier keys that are in the allowed list (OPTION is documented as a synonym for ALT)
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click on the element with id as "example-filter"
  And press SHIFT
  And press CONTROL
  And press CTRL
  And press ALT
  And press OPTION
  And press META
  And press COMMAND
  And check that screen contains "Filter examples"

@web_remaining @print_content @rem_print_1 @src_print_content
Scenario: print debug contents of web table (short form) and read variable and print the value
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Sortable Data Tables"
  And check that screen contains "Data Tables"
#print debug contents of web table "<string>" (the short form; features.zip only has the "with id as" form)
  And print debug contents of web table "#table1"
  And print debug contents of web table ".tablesorter"
  And print debug contents of web table with text "Last Name"
  And print debug contents of web table with class "tablesorter"
#read variable "<string>" and print the value
  And read value from "Last Name" and save it as "headerText"
  And read variable "headerText" and print the value

@web_remaining @click_extra @rem_click_table_short @src_click_extra
Scenario: click in web table "<string>" where column <int> contains "<string>" then column <int> (short form)
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Sortable Data Tables"
  And check that screen contains "Data Tables"
  And print debug contents of web table "#table1"
  And click in web table "#table1" where column 1 contains "Smith" then column 6
  And print debug contents of web table "#table1"
  And click in web table "#table1" where column 1 equals "Doe" then column 6

@web_remaining @variables_in_steps @rem_var_1 @src_variables_in_steps
Scenario: {variable} in click, hover, type, select and clear targets
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And generate "Checkboxes" and save it as "linkName"
  And generate "Filter examples" and save it as "filterLabel"
  And generate "hello" and save it as "typedWord"
  And hover over "{linkName}" with exact phrase
  And type "{typedWord}" into "{filterLabel}" with exact phrase
  And read value from the element with id as "example-filter" and save it as "filterValue"
  And print value of "filterValue"
  And check that variable {filterValue} is equals to "hello" and continue
  And click on the element with id as "example-filter"
  And clear text
  And click "{linkName}" with exact phrase
  And wait 2 secs
  And check that screen contains "checkbox 1"
  And go back

@web_remaining @variables_in_steps @rem_var_2 @src_variables_in_steps
Scenario: {variable} in select and scroll targets
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large Form"
  And generate "Germany" and save it as "countryName"
  And generate "Country" and save it as "countryList"
  And select "{countryName}" from list "{countryList}"
  And read value from the element with id as "country" and save it as "countryValue"
  And print value of "countryValue"
  And check that variable {countryValue} is equals to "de" and continue
  And generate "Country" and save it as "scrollTarget"
  And scroll down until screen contains "{scrollTarget}"

@web_remaining @string_and_generate @rem_generate_1 @src_string_and_generate
Scenario: generate "<regex>" and save it as "<string>" (literal text, digits, date offset)
  And generate "Hello World" and save it as "literalText"
  And print value of "literalText"
  And check that variable {literalText} is equals to "Hello World" and continue
  And generate "[A-Z]{4}[0-9]{4}" and save it as "orderId"
  And print value of "orderId"
  And read variable "orderId" and print the value
  And generate "[a-f0-9]{32}" and save it as "hexId"
  And print value of "hexId"
  And generate "\d{6}" and save it as "sixDigits"
  And print value of "sixDigits"
  And generate "\d{4}-\d{2}-\d{2}{3}" and save it as "inThreeDays"
  And print value of "inThreeDays"
  And generate "\d{4}-\d{2}-\d{2}{-3}" and save it as "threeDaysAgo"
  And print value of "threeDaysAgo"

@web_remaining @string_and_generate @rem_string_1 @src_string_and_generate
Scenario: convert, trim, replace, concatenate (variable name form)
  And generate "Hello World" and save it as "greeting"
  And convert "greeting" to lowercase and save as "lowerGreeting"
  And convert "greeting" to uppercase and save as "upperGreeting"
  And convert "greeting" to camelcase and save as "camelGreeting"
  And convert "greeting" to title case and save as "titleGreeting"
  And print value of "lowerGreeting"
  And print value of "upperGreeting"
  And print value of "camelGreeting"
  And print value of "titleGreeting"
  And check that variable {lowerGreeting} is equals to "hello world" and continue
  And check that variable {upperGreeting} is equals to "HELLO WORLD" and continue
  And check that variable {titleGreeting} is equals to "Hello World" and continue
  And check that variable {camelGreeting} is equals to "helloWorld" and continue
  And generate "  padded text  " and save it as "padded"
  And trim whitespace from "padded" and save as "trimmed"
  And print value of "trimmed"
  And check that variable {trimmed} is equals to "padded text" and continue
  And replace "World" with "QA" in "greeting" and save as "replaced"
  And print value of "replaced"
  And check that variable {replaced} is equals to "Hello QA" and continue
  And generate "Jane" and save it as "firstName"
  And generate "Doe" and save it as "lastName"
  And concatenate "firstName" and "lastName" and save as "fullName"
  And print value of "fullName"
  And check that variable {fullName} is equals to "JaneDoe" and continue
  And capitalize first letter of "lastName" and save as "capName"
  And print value of "capName"

@web_remaining @string_and_generate @rem_string_2 @src_string_and_generate
Scenario: get, remove, extract (variable name form)
  And generate "Bearer abc-123-xyz\.txt" and save it as "tokenText"
  And get first 6 characters from "tokenText" and save as "firstSix"
  And get last 4 characters from "tokenText" and save as "lastFour"
  And print value of "firstSix"
  And print value of "lastFour"
  And check that variable {firstSix} is equals to "Bearer" and continue
  And check that variable {lastFour} is equals to ".txt" and continue
  And remove prefix "Bearer " from "tokenText" and save as "noPrefix"
  And remove suffix ".txt" from "tokenText" and save as "noSuffix"
  And print value of "noPrefix"
  And print value of "noSuffix"
  And check that variable {noPrefix} is equals to "abc-123-xyz.txt" and continue
  And check that variable {noSuffix} is equals to "Bearer abc-123-xyz" and continue
#remove "<string>" from "<string>" (removes every match of the text, unverified)
  And remove "-" from "tokenText" and save as "noDash"
  And print value of "noDash"
  And check that variable {noDash} is equals to "Bearer abc123xyz.txt" and continue
#extract substring ... starting at position <int> and ending at position <int> (is position 1 based? is the end included? unverified)
  And extract substring from "tokenText" starting at position 1 and ending at position 6 and save it as "subText"
  And print value of "subText"
#extract text between "<string>" and "<string>"
  And generate "id=\[42\];" and save it as "bracketText"
  And extract text between "[" and "]" from "bracketText" and save as "betweenText"
  And print value of "betweenText"
  And check that variable {betweenText} is equals to "42" and continue

@web_remaining @string_and_generate @rem_brace @probe @src_string_and_generate
Scenario: is the quoted source a variable name or the literal text
  And generate "hello there" and save it as "plainText"
  And convert "plainText" to uppercase and save as "byName"
  And convert "{plainText}" to uppercase and save as "byBraces"
  And convert "hello there" to uppercase and save as "byLiteral"
  And print value of "byName"
  And print value of "byBraces"
  And print value of "byLiteral"

@web_remaining @date_steps @rem_date_1 @src_date_steps
Scenario: date commands with fixed dates (output format is unverified)
#save "<string>" as "<string>" in "<string>": the reference says the first value is a cache key (no braces) holding an ISO yyyy-MM-dd date. "parsedDate" is yyyy-MM-dd, so it qualifies.
  And parse date "12/25/2023" from format "MM/dd/yyyy" to format "yyyy-MM-dd" and save as "parsedDate"
  And print value of "parsedDate"
  And check that variable {parsedDate} is equals to "2023-12-25" and continue
  And get current date in format "yyyy-MM-dd" and save as "todayDate"
  And print value of "todayDate"
  And get current date time in format "yyyy-MM-dd HH:mm:ss" and save as "nowStamp"
  And print value of "nowStamp"
  And get current date time in format "yyyyMMddHHmmss" and save as "nowCompact"
  And print value of "nowCompact"
  And adjust 10 days to "parsedDate" and save as "plusTen"
  And adjust 2 weeks from "parsedDate" and save as "minusTwoWeeks"
  And print value of "plusTen"
  And print value of "minusTwoWeeks"
  And check that variable {plusTen} contains "2024-01-04" and continue
  And check that variable {minusTwoWeeks} contains "2023-12-11" and continue
  And save "parsedDate" as "MM/dd/yyyy" in "usFormat"
  And print value of "usFormat"
  And check that variable {usFormat} is equals to "12/25/2023" and continue

@web_remaining @date_steps @rem_date_2 @src_date_steps
Scenario: compare date, day of week, parts of a date, start and end of month and year, calculate
  And generate "2023-12-25" and save it as "baseDate"
  And compare date "2023-01-01" is "before" "2023-12-31" and save result as "isBefore"
  And compare date "2023-12-31" is "after" "2023-01-01" and save result as "isAfter"
  And compare date "2023-06-15" is "equal" "2023-06-15" and save result as "isEqual"
  And compare date "2023-12-31" is "before" "2023-01-01" and save result as "isNotBefore"
  And print value of "isBefore"
  And print value of "isAfter"
  And print value of "isEqual"
  And print value of "isNotBefore"
  And check that variable {isBefore} is equals to "true" and continue
  And check that variable {isNotBefore} is equals to "false" and continue
  And get day of week from "{baseDate}" and save as "dayName"
  And print value of "dayName"
  And check that variable {dayName} contains "MON" and continue
  And get "day" from date "{baseDate}" and save as "dayPart"
  And get "month" from date "{baseDate}" and save as "monthPart"
  And get "year" from date "{baseDate}" and save as "yearPart"
  And print value of "dayPart"
  And print value of "monthPart"
  And print value of "yearPart"
  And check that variable {yearPart} is equals to "2023" and continue
  And get start of month from "{baseDate}" and save as "monthStart"
  And get end of month from "{baseDate}" and save as "monthEnd"
  And get start of year from "{baseDate}" and save as "yearStart"
  And get end of year from "{baseDate}" and save as "yearEnd"
  And print value of "monthStart"
  And print value of "monthEnd"
  And print value of "yearStart"
  And print value of "yearEnd"
  And check that variable {monthStart} contains "2023-12-01" and continue
  And check that variable {monthEnd} contains "2023-12-31" and continue
  And check that variable {yearStart} contains "2023-01-01" and continue
  And check that variable {yearEnd} contains "2023-12-31" and continue
  And calculate days between "2025-07-01" and "2025-07-10" and save as "dayDiff"
  And print value of "dayDiff"
  And check that variable {dayDiff} is equals to "9" and continue
  And calculate difference between "2023-01-01" and "2023-12-31" in "weeks" and save as "weeksDiff"
  And print value of "weeksDiff"
  And calculate difference between "2023-01-01" and "2023-12-31" in "months" and save as "monthsDiff"
  And print value of "monthsDiff"

@web_remaining @conditional_and_subroutine @rem_subroutine_1 @wip @src_conditional_and_subroutine
Scenario: create sub-routine "<string>" with the following steps, then execute sub-routine
  And create sub-routine "qaGoHome" with the following steps:
    """
    And click on the element with class "home-link"
    And check that screen contains "Welcome to the-internet"
    """
  And execute sub-routine "qaGoHome"

@web_remaining @conditional_and_subroutine @rem_subroutine_2 @wip @src_conditional_and_subroutine
Scenario: execute sub-routine in a second scenario
  And execute sub-routine "qaGoHome"
  And check that screen contains "Welcome to the-internet"

@web_remaining @file_operations @rem_upload_1 @wip @src_file_operations
Scenario: upload file "<string>" to "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "File Upload" with exact phrase
  And wait 2 secs
#upload file "<string>" to "<string>"
  And upload file "/etc/hosts" to "#file-upload"
  And click on the element with id as "file-submit"
  And wait 2 secs
  And check that screen contains "hosts"

@web_remaining @file_operations @rem_upload_2 @wip @src_file_operations
Scenario: upload file "<string>" to the <ordinal> "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "File Upload" with exact phrase
  And wait 2 secs
#upload file "<string>" to the <ordinal> "<string>"
  And upload file "/etc/hosts" to the 1st "#file-upload"
  And click on the element with id as "file-submit"
  And wait 2 secs
  And check that screen contains "hosts"

@web_remaining @file_operations @rem_upload_3 @wip @src_file_operations
Scenario: upload file to a CSS selector (the reference example uses input[type='file'])
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "File Upload" with exact phrase
  And wait 2 secs
  And upload file "/etc/hosts" to "input#file-upload"
  And click on the element with id as "file-submit"
  And wait 2 secs
  And check that screen contains "hosts"

@web_remaining @set_location_permission @rem_location_1 @wip @src_set_location_permission
Scenario: set location permission to allow with a named location, then to block
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Browser Permissions"
#set location permission to (allow|block)[ with location "<string>" ]
  And set location permission to allow with location "Delhi"
  And set location permission to block
  And set location permission to allow
  And capture screenshot
  And check that screen contains "Browser Permissions"

@web_remaining @scroll_horizontal @rem_hscroll_1 @src_scroll_horizontal
Scenario: scroll (left|right) until screen contains "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And capture screenshot
  And scroll right until screen contains "50.50"
  And capture screenshot
  And scroll left until screen contains "1.1"
  And capture screenshot
  And go back
  And wait 2 secs

@web_remaining @scroll_horizontal @rem_hscroll_2 @src_scroll_horizontal
Scenario: scroll right until screen contains "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And scroll right until screen contains "50.50" with exact phrase
  And capture screenshot
  And go back
  And wait 2 secs

@web_remaining @scroll_horizontal @rem_hscroll_4 @wip @probe @src_scroll_horizontal
Scenario: scroll (left|right) (on|within) "<string>" until screen contains "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element with class "home-link"
  And click "Large & Deep DOM"
  And wait 2 secs
  And scroll right on "Large & Deep DOM" until screen contains "50.50"
  And capture screenshot
  And scroll left within "Large & Deep DOM" until screen contains "1.1"
  And capture screenshot
  And go back
  And wait 2 secs