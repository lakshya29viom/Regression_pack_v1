Feature: check that checkbox "<text>" is checked
#Each scenario passes only if the checkbox check works. An amber (skipped) or failed check means the issue is still there.

@checkbox_issue @checkbox_1
Scenario: checkbox 2 is checked by default (Checkboxes page)
  And reset app "default"
  And wait 2 secs
  And click "Checkboxes" with exact phrase
  And wait 2 secs
  And check that screen contains "checkbox 1"
  And check that checkbox "checkbox 1" is unchecked
  And capture screenshot
  And check that checkbox "checkbox 2" is checked

@checkbox_issue @checkbox_2
Scenario: Testing is checked after a click (Large Form, label beside the box)
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And check that checkbox "Testing" is unchecked
  And click "Testing"
  And wait 2 secs
  And capture screenshot
  And check that checkbox "Testing" is checked

@checkbox_issue @checkbox_3
Scenario: I accept the terms is checked after a click (Large Form, label under the box)
  And reset app "default"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And check that checkbox "I accept the terms" is unchecked
  And click "I accept the terms"
  And wait 2 secs
  And capture screenshot
  And check that checkbox "I accept the terms" is checked