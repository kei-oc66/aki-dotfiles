import XMonad
import XMonad.Util.EZConfig (additionalKeysP)

myTerminal :: String
myTerminal = "kitty"

myModMask :: KeyMask
myModMask = mod1Mask

myBorderWidth :: Dimension
myBorderWidth = 2

myNormalBorderColor, myFocusedBorderColor :: String
myNormalBorderColor = "#444444"
myFocusedBorderColor = "#88c0d0"

myWorkspace :: [String]
myWorkspace = ["1", "2", "3", "4", "5"]

myKeys :: [(String, X ())]
myKeys =
  [ ("M-d", spawn "rofi -show drun"),
    ("M-q", kill),
    ("M-S-r", spawn "xmonad --restart"),
    ("M-S-c", spawn "xmonad --recompile && xmonad --restart"),
    ("M-t", spawn myTerminal),
    ("M-b", spawn "librewolf"),
    ("M-e", spawn "emacs")
  ]

main :: IO ()
main =
  xmonad $
    def
      { terminal = myTerminal,
        modMask = myModMask,
        borderWidth = myBorderWidth,
        normalBorderColor = myNormalBorderColor,
        focusedBorderColor = myFocusedBorderColor,
        workspaces = myWorkspace
      }
      `additionalKeysP` myKeys
