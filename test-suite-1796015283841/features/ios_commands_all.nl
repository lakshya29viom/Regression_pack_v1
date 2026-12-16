@all_ios
Feature: ios_commands_all

@ios_1 @src_app_handling
Scenario: reset app "default" opens the Settings home (run this first)
  And reset app "default"
  And wait 3 secs
  And check that screen contains "General"
  And click "Display & Brightness"
  And wait 2 secs
  And check that screen contains "Text Size"
  And reset app "default"
  And wait 3 secs
  And check that screen contains "General"

@ios_2 @src_app_handling
Scenario: relaunch the app and restore the app to the foreground
  And reset app "default"
  And wait 3 secs
  And check that screen contains "General"
#relaunch the app
  And relaunch the app
  And wait 3 secs
  And check that screen contains "General"
#restore the app to the foreground
  And restore the app to the foreground
  And wait 2 secs
  And check that screen contains "General"

@ios_3 @src_click
Scenario: click
  And reset app "default"
  And wait 3 secs
#click "<string>"
  And click "Display & Brightness"
  And wait 2 secs
  And check that screen contains "Text Size"
  And go back
  And wait 2 secs
#click "<string>" with exact phrase
  And click "Sounds & Haptics" with exact phrase
  And wait 2 secs
  And check that screen contains "Ringtone"
  And go back
  And wait 2 secs
#click on the element to the below of "<string>"
  And click on the element to the below of "General"
  And wait 2 secs
  And check that screen contains "VoiceOver"
  And go back
  And wait 2 secs
#click on the element to the above of "<string>"
  And click on the element to the above of "Accessibility"
  And wait 2 secs
  And check that screen contains "About"
  And go back
  And wait 2 secs
  And check that screen contains "General"

@ios_7 @src_scroll
Scenario: scroll (up|down) until screen contains "<string>"
  And reset app "default"
  And wait 3 secs
#scroll (up|down) until screen contains "<string>"
  And scroll down until screen contains "Privacy & Security"
  And wait 2 secs
  And check that screen contains "Privacy & Security"
  And scroll up until screen contains "General"
  And wait 2 secs
  And check that screen contains "General"
#scroll (up|down) until screen contains "<string>" with exact phrase
  And scroll down until screen contains "Privacy & Security" with exact phrase
  And wait 2 secs
  And scroll up until screen contains "General" with exact phrase
  And wait 2 secs
  And check that screen contains "General"

@ios_9 @src_list_interactions
Scenario: select from list "<string>" (Auto-Lock on the Display & Brightness page)
  And reset app "default"
  And wait 3 secs
  And click "Display & Brightness"
  And wait 2 secs
  And check that screen contains "Auto-Lock"
#select "<string>" from list "<string>"
  And select "1 Minute" from list "Auto-Lock"
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Auto-Lock"
  And go back
  And wait 2 secs

@ios_10 @src_list_interactions
Scenario: select index <int> from list "<string>" with exact phrase (Auto-Lock on the Display & Brightness page)
  And reset app "default"
  And wait 3 secs
  And click "Display & Brightness"
  And wait 2 secs
  And check that screen contains "Auto-Lock"
#select "<string>" from list "<string>" with exact phrase
  And select "2 Minutes" from list "Auto-Lock" with exact phrase
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Auto-Lock"
#select index <int> from list "<string>"
  And select index 2 from list "Auto-Lock"
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Auto-Lock"
#select index <int> from list "<string>" with exact phrase
  And select index 1 from list "Auto-Lock" with exact phrase
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Auto-Lock"
  And go back
  And wait 2 secs

@ios_11 @src_read
Scenario: read value and use {variable} in click
  And reset app "default"
  And wait 3 secs
#read value from "<string>" and save it as "<string>"
  And read value from "Display" and save it as "itemText"
  And print value of "itemText"
  And check that variable {itemText} is equals to "Display & Brightness" and continue
#read variable "<string>" and print the value
  And read variable "itemText" and print the value
  And generate "Notifications" and save it as "itemName"
  And click "{itemName}" with exact phrase
  And wait 2 secs
  And check that screen contains "Show Previews"
  And go back
  And wait 2 secs

@ios_12 @src_wait @src_navigation
Scenario: wait for "<string>" and go to next element
  And reset app "default"
  And wait 3 secs
  And click "Display & Brightness"
#wait for "<string>"
  And wait for "Text Size"
#wait for "<string>" with exact phrase
  And wait for "Text Size" with exact phrase
#go to next element
  And go to next element
  And go to next element
  And wait 2 secs
  And check that screen contains "Text Size"
  And go back
  And wait 2 secs

@ios_6 @src_enter @src_type @src_hide_keyboard
Scenario: enter, type, press and hide keyboard in the settings search (keep this last)
  And reset app "default"
  And wait 3 secs
  And click "Search" with exact phrase
  And wait 2 secs
#enter "<string>"
  And enter "dark"
  And wait 2 secs
  And check that screen contains "dark"
#hide keyboard
  And hide keyboard
  And wait 1 sec
#type "<string>"
  And type "bright"
  And wait 2 secs
  And check that screen contains "darkbright"
#press <char>
  And press s
  And wait 1 sec
  And check that screen contains "darkbrights"
#press ENTER
  And press ENTER
  And wait 2 secs
  And click "Cancel"
  And wait 2 secs
  And check that screen contains "General"