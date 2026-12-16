Feature: Issues reported for Nimble (one scenario per item)
#Each scenario is written to pass if the command works. A failure or an amber result means the issue is still there.

@nimble_issue @issue_1
Scenario: right click on the element to the above of "<string>" with exact phrase
  And reset app "default"
  And wait 2 secs
  And right click on the element to the above of "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@nimble_issue @issue_2
Scenario: click on the element to the left of "<string>"
  And reset app "default"
  And wait 2 secs
  And click on the element to the left of "Drag and Drop" with exact phrase
  And wait 2 secs
  And check that screen contains "A/B Test"
  And go back
  And wait 2 secs

@nimble_issue @issue_3
Scenario: clear text (simpler form: click the field, then clear text)
  And reset app "default"
  And wait 2 secs
  And enter "zzzz" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "No examples match."
  And click on the element with id as "example-filter"
  And clear text
  And wait 2 secs
  And check that screen contains "A/B Testing"

@nimble_issue @issue_4
Scenario: wait for "<string>"
  And reset app "default"
  And wait 2 secs
  And wait for "Welcome to the-internet"
  And wait for "Available Examples" with exact phrase

@nimble_issue @issue_5
Scenario: drag "<string>" and drop it on "<string>"
  And reset app "default"
  And wait 2 secs
  And click "Drag and Drop" with exact phrase
  And wait 2 secs
  And drag "A" and drop it on "B"
  And wait 2 secs
  And capture screenshot
#expect in the screenshot: the columns have swapped, so "B" now appears before "A"
  And go back
  And wait 2 secs

@nimble_issue @issue_6
Scenario: check that "Favorite" appears 2 times on screen
  And reset app "default"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Favorite" appears 2 times on screen
  And go back
  And wait 2 secs

@nimble_issue @issue_7
Scenario: check that checkbox "<string>" is checked (checkbox with its label beside it)
#The Large Form page has no "Accept Terms". Its checkboxes are Testing, Automation, DevOps and "I accept the terms".
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And click "Testing"
  And wait 2 secs
  And check that checkbox "Testing" is checked

@nimble_issue @issue_8
Scenario: check that checkbox "I accept the terms" is checked (label text under the checkbox)
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And click "I accept the terms"
  And wait 2 secs
  And check that checkbox "I accept the terms" is checked
