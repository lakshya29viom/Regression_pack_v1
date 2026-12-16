Feature: Known Studio errors

@known_error @err_1
Scenario: restore the app to the foreground (restoreApp is not supported for this platform)
  And reset app "default"
  And wait 2 secs
  And restore the app to the foreground
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@known_error @err_2
Scenario: read screen and save it as (only supported for mainframe or IBM i)
  And reset app "default"
  And wait 2 secs
  And read screen and save it as "screenContent"
  And print value of "screenContent"

@known_error @err_3
Scenario: check that variable contains either of the following (UnsupportedOperationException)
  And reset app "default"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And read value from "Radio Buttons" and save it as "pageTitle"
  And check that variable {pageTitle} contains either of the following
    | Radio |
    | Checkbox |

@known_error @err_4
Scenario: check that screen contains following and save it as (saved variable is null)
  And reset app "default"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains following and save it as "listResult"
    | Radio Buttons |
    | Favorite color |
  And print value of "listResult"
  And check that variable {listResult} is equals to "true"

@known_error @err_5
Scenario: check that checkbox is checked (checkbox text next to the box, no label element)
  And reset app "default"
  And wait 2 secs
  And click "Checkboxes" with exact phrase
  And wait 2 secs
  And check that screen contains "checkbox 1"
  And check that checkbox "checkbox 1" is unchecked
  And check that checkbox "checkbox 2" is checked

@known_error @err_6
Scenario: click "<string>" inside button (Login button not found)
  And reset app "default"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click "Login" inside button
  And wait 2 secs
  And check that screen contains "Your username is invalid!"

@known_error @err_7
Scenario: clear text from "<visible text>" (No clearable element: input, textarea, native HTML select)
  And reset app "default"
  And wait 2 secs
  And enter "zzzz" into "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "No examples match."
  And clear text from "Filter examples" with exact phrase
  And wait 2 secs
  And check that screen contains "A/B Testing"

@known_error @err_8
Scenario: slide the "<string>" by <int> points to the right (slider id is not found, heading text moves nothing)
  And reset app "default"
  And wait 2 secs
  And click "Horizontal Slider"
  And wait 2 secs
  And slide the "range" by 50 points to the right
  And wait 2 secs
  And read value from the element with id as "range" and save it as "sliderAfter"
  And print value of "sliderAfter"
  And check that variable {sliderAfter} is not equals to "0"

@known_error @err_9
Scenario: switch to the 1st frame (text inside the frame is not seen)
  And reset app "default"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Frames" with exact phrase
  And click "iFrame" with exact phrase
  And switch to the 1st frame
  And check that screen contains "Your content goes here."

@known_error @err_10
Scenario: switch to last opened frame (frame content such as "LEFT" is not seen)
  And reset app "default"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Nested Frames"
  And switch to last opened frame
  And check that screen contains "LEFT"

@known_error @err_11
Scenario: switch to child frame (frame content such as "LEFT" is not seen)
  And reset app "default"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Nested Frames"
  And switch to the 1st frame
  And switch to child frame
  And check that screen contains "LEFT"

@known_error @err_12
Scenario: click on the element with id as "tinymce" after switch to the 1st frame (not found)
  And reset app "default"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Frames" with exact phrase
  And click "iFrame" with exact phrase
  And switch to the 1st frame
  And click on the element with id as "tinymce"

@known_error @err_13
Scenario: steps inside a false if still run (generate inside a false if)
  And generate "active" and save it as "status"
  And generate "no" and save it as "result"
  And if (status Equals inactive)
  And generate "yes" and save it as "result"
  And endif
  And print value of "result"
  And check that variable {result} is equals to "no"