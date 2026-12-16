Feature: Known Studio errors (web, part 2)
#Found while running web_commands_remaining. Each scenario is written to pass if the command works the way the
#Command Reference describes it. A failure means the issue is still there.
#Run all of them with @known_error_new. They also carry @known_error, like errors.feature.

@known_error @known_error_new @err_14
Scenario: extract substring using the pattern from a variable name (the step reads "orderText" as the text itself)
#Reference: "Extracts a substring from a cached string using a regular expression pattern"
#Seen: java.lang.IllegalArgumentException: No match found for the regex pattern.
#Works with the text written in the step, or with "{orderText}" in braces.
  And generate "Order ABC1234 shipped" and save it as "orderText"
  And extract substring from "orderText" using the pattern "[A-Z]{3}[0-9]{4}" and save it as "orderCode"
  And print value of "orderCode"
  And check that variable {orderCode} is equals to "ABC1234"

@known_error @known_error_new @err_15
Scenario: extract substring by position from a variable name (the step cuts the name, not its value)
#Reference: "Extracts a substring from a cached string starting and ending at specified positions"
#Seen earlier: from "tokenText" positions 1 to 6 gave "okenT", which is cut from the word "tokenText".
#extract text between ... from "bracketText" does read the variable, so the three extract steps do not behave the same.
  And generate "Hello World" and save it as "sourceString"
  And extract substring from "sourceString" starting at position 0 and ending at position 5 and save it as "subText"
  And print value of "subText"
  And check that variable {subText} is equals to "Hello"

@known_error @known_error_new @err_16
Scenario: extract substring positions are not explained (counts from 0 and leaves out the end position)
#The reference does not say how positions are counted. Read the plain way, positions 1 to 5 of "Hello World" are "Hello".
#Expected to give "ello" instead: counting starts at 0 and the end position is not included.
  And extract substring from "Hello World" starting at position 1 and ending at position 5 and save it as "posText"
  And print value of "posText"
  And check that variable {posText} is equals to "Hello"

@known_error @known_error_new @err_17
Scenario: scroll (left|right) on "<string>" does not scroll a page (only a box with its own scroll bar)
#Reference: "One horizontal page scroll on a container identified by visible text or xpath"
#Seen: OperationFailedException: No horizontal scrollable container found for the given element (direction=right).
#Same error on "Large & Deep DOM", "xpath://html" and "xpath://table[@id='large-table']/..".
#scroll right until screen contains "50.50" works on this page.
  And reset app "default"
  And wait 2 secs
  And click "Large & Deep DOM"
  And wait 2 secs
  And scroll right on "Large & Deep DOM"
  And wait 1 sec
  And capture screenshot

@known_error @known_error_new @err_18
Scenario: enter into field on the right of "<string>" needs the box on exactly the same line (Birthday and Age)
#Seen: ElementNotFoundException: No input field to the right of text [Birthday]
#Birthday and Age share a row on Large Form, but the labels sit a little higher than the boxes.
#The same step passed on a test page where the text and boxes line up exactly.
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And enter "30" into field on the right of "Birthday" with exact phrase
  And read value from field on the below of "Age" and save it as "ageEntered" with exact phrase
  And print value of "ageEntered"
  And check that variable {ageEntered} is equals to "30"

@known_error @known_error_new @err_19
Scenario: read and enter pick different fields for the same label ("left of Copy")
#read value from field on the left/right uses the page code order, enter into field on the left/right uses the screen position.
#So read finds the "Text to copy" box from "left of Copy", but enter finds nothing, because on screen the box is above the button.
#Seen: ElementNotFoundException: No input field to the left of text [Copy]
  And reset app "default"
  And wait 2 secs
  And click "Browser Permissions"
  And wait 2 secs
  And read value from field on the left of "Copy" and save it as "leftOfCopy"
  And print value of "leftOfCopy"
  And check that variable {leftOfCopy} is equals to "Copied from the-internet" and continue
  And enter "typed on the left" into field on the left of 1st "Copy" with exact phrase
  And read value from field on the left of "Copy" and save it as "leftOfCopyAfter"
  And check that variable {leftOfCopyAfter} is equals to "typed on the left"