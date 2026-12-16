@all_mobile
Feature: mobile_commands_all

@mobile_1 @src_app_handling
Scenario: reset app "default" opens the Settings home (run this first)
  And reset app "default"
  And wait 3 secs
  And check that screen contains "Network & internet"
  And click "Display"
  And wait 2 secs
  And check that screen contains "Dark theme"
  And reset app "default"
  And wait 3 secs
  And check that screen contains "Network & internet"

@mobile_2 @src_app_handling
Scenario: relaunch the app and restore the app to the foreground
  And reset app "default"
  And wait 3 secs
  And check that screen contains "Network & internet"
#relaunch the app
  And relaunch the app
  And wait 3 secs
  And check that screen contains "Network & internet"
#restore the app to the foreground
  And restore the app to the foreground
  And wait 2 secs
  And check that screen contains "Network & internet"

@mobile_3 @src_click
Scenario: click
  And reset app "default"
  And wait 3 secs
#click "<string>"
  And click "Display"
  And wait 2 secs
  And check that screen contains "Dark theme"
  And go back
  And wait 2 secs
#click "<string>" with exact phrase
  And click "Sound & vibration" with exact phrase
  And wait 2 secs
  And check that screen contains "Sound & vibration"
  And go back
  And wait 2 secs
#click on the element to the below of "<string>"
  And click on the element to the below of "Network & internet"
  And wait 2 secs
  And check that screen contains "Connected devices"
  And go back
  And wait 2 secs
#click on the element to the above of "<string>"
  And click on the element to the above of "Connected devices"
  And wait 2 secs
  And check that screen contains "Airplane mode"
  And go back
  And wait 2 secs
  And check that screen contains "Network & internet"

@mobile_7 @src_scroll
Scenario: scroll (up|down) until screen contains "<string>"
  And reset app "default"
  And wait 3 secs
#scroll (up|down) until screen contains "<string>"
  And scroll down until screen contains "System"
  And wait 2 secs
  And check that screen contains "System"
  And scroll up until screen contains "Network & internet"
  And wait 2 secs
  And check that screen contains "Network & internet"
#scroll (up|down) until screen contains "<string>" with exact phrase
  And scroll down until screen contains "System" with exact phrase
  And wait 2 secs
  And scroll up until screen contains "Network & internet" with exact phrase
  And wait 2 secs
  And check that screen contains "Network & internet"

@mobile_9 @src_list_interactions
Scenario: select from list "<string>" (Screen timeout on the Display page)
  And reset app "default"
  And wait 3 secs
  And click "Display"
  And wait 2 secs
  And check that screen contains "Screen timeout"
#select "<string>" from list "<string>"
  And select "1 minute" from list "Screen timeout"
  And wait 2 secs
  And check that screen contains "Screen timeout"
  And go back
  And wait 2 secs

@mobile_10 @src_list_interactions
Scenario: select index <int> from list "<string>" with exact phrase (Screen timeout on the Display page)
  And reset app "default"
  And wait 3 secs
  And click "Display"
  And wait 2 secs
  And check that screen contains "Screen timeout"
#select "<string>" from list "<string>" with exact phrase
  And select "2 minutes" from list "Screen timeout" with exact phrase
  And wait 2 secs
  And check that screen contains "Screen timeout"
#select index <int> from list "<string>"
  And select index 2 from list "Screen timeout"
  And wait 2 secs
  And check that screen contains "Screen timeout"
#select index <int> from list "<string>" with exact phrase
  And select index 1 from list "Screen timeout" with exact phrase
  And wait 2 secs
  And check that screen contains "Screen timeout"
  And go back
  And wait 2 secs

@mobile_11 @src_read
Scenario: read value and use {variable} in click
  And reset app "default"
  And wait 3 secs
#read value from "<string>" and save it as "<string>"
  And read value from "Display" and save it as "itemText"
  And print value of "itemText"
  And check that variable {itemText} is equals to "Display & touch" and continue
#read variable "<string>" and print the value
  And read variable "itemText" and print the value
  And generate "Notifications" and save it as "itemName"
  And click "{itemName}" with exact phrase
  And wait 2 secs
  And check that screen contains "Notification history"
  And go back
  And wait 2 secs

@mobile_12 @src_wait @src_navigation
Scenario: wait for "<string>" and go to next element
  And reset app "default"
  And wait 3 secs
  And click "Display"
#wait for "<string>"
  And wait for "Dark theme"
#wait for "<string>" with exact phrase
  And wait for "Dark theme" with exact phrase
#go to next element
  And go to next element
  And go to next element
  And wait 2 secs
  And check that screen contains "Dark theme"
  And go back
  And wait 2 secs

@mobile_6 @src_enter @src_type @src_hide_keyboard
Scenario: enter, type, press and hide keyboard in the settings search (keep this last)
  And reset app "default"
  And wait 3 secs
  And click "Search settings"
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
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs
  And check that screen contains "Network & internet"