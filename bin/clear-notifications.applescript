tell application "System Events"
  if not (exists process "NotificationCenter") then return
  tell process "NotificationCenter"
    repeat 30 times
      set didClear to false
      try
        set els to entire contents of window 1
      on error
        exit repeat
      end try
      repeat with e in els
        try
          set acts to (actions of e whose name contains "Clear All" or name contains "Close")
          if acts is not {} then
            perform item 1 of acts
            set didClear to true
            exit repeat
          end if
        end try
      end repeat
      if not didClear then exit repeat
      delay 0.2
    end repeat
  end tell
end tell
