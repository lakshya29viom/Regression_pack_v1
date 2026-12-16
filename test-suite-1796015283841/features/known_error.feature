Feature: Known Studio errors (mobile)

@known_error
Scenario: tap near "<string>" with offset x <int> (UnsupportedCommandException on Android)
  And reset app "default"
  And wait 3 secs
  And tap near "Display" with offset x 200
  And wait 2 secs
  And check that screen contains "Dark theme"

@known_error
Scenario: long press "<string>" (UnsupportedCommandException on Android)
  And reset app "default"
  And wait 3 secs
  And long press "Display"
  And wait 2 secs
  And check that screen contains "Network & internet"

@known_error
Scenario: clear text from "<string>" without an ordinal (intermittent: has only 1 matching targets, but index 2 was requested)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And enter "dark"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And clear text from "dark"
  And wait 2 secs
  And check that screen does not contain "dark"

@known_error
Scenario: clear text from "<string>" with exact phrase (has only 1 matching targets, but index 2 was requested)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And enter "dark"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And clear text from "dark" with exact phrase
  And wait 2 secs
  And check that screen does not contain "dark"

@known_error
Scenario: clear text from the <ordinal> "<string>" with exact phrase (has only 1 matching targets, but index 2 was requested)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And enter "dark"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And clear text from the 1st "dark" with exact phrase
  And wait 2 secs
  And check that screen does not contain "dark"

@known_error
Scenario: clear text from the <ordinal> "<string>" (intermittent: the step passes but the field is not cleared, or it fails with index 2 was requested)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And enter "dark"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And clear text from the 1st "dark"
  And wait 2 secs
  And check that screen does not contain "dark"

@known_error
Scenario: press BACKSPACE (the character is not deleted after hide keyboard and type)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
  And wait 2 secs
  And enter "zqxk"
  And wait 2 secs
  And hide keyboard
  And wait 1 sec
  And type "w"
  And wait 1 sec
  And press BACKSPACE
  And wait 1 sec
  And check that screen does not contain "zqxkw"