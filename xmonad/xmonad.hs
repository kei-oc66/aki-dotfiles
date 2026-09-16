import XMonad
import XMonad.Hooks.EwmhDesktops (ewmh, ewmhFullscreen)
import XMonad.Hooks.ManageDocks (avoidStruts, docks)
import XMonad.Hooks.StatusBar
import XMonad.Hooks.StatusBar.PP
import XMonad.Layout.ToggleLayouts (ToggleLayout (Toggle), toggleLayouts)
import XMonad.StackSet qualified as W
import XMonad.Util.EZConfig (additionalKeysP)
import XMonad.Util.Run (spawnPipe)

myTerminal :: String
myTerminal = "kitty"

myModMask :: KeyMask
myModMask = mod1Mask

myBorderWidth :: Dimension
myBorderWidth = 2

myNormalBorderColor, myFocusedBorderColor :: String
myNormalBorderColor = "#444444"
myFocusedBorderColor = "#88c0d0"

myWorkspaces :: [String]
myWorkspaces = ["1", "2", "3", "4", "5", "6"]

myKeys :: [(String, X ())]
myKeys =
  [ ("M-d", spawn "rofi -show drun"),
    ("M-q", kill),
    ("M-S-r", spawn "xmonad --restart"),
    ("M-S-c", spawn "xmonad --recompile && xmonad --restart"),
    ("M-t", spawn myTerminal),
    ("M-b", spawn "librewolf"),
    ("M-f", sendMessage (Toggle "Full")),
    ("M-e", spawn "emacs"),
    ("M-h", windows W.focusUp),
    ("M-l", windows W.focusDown),
    ("M-S-h", windows W.swapUp),
    ("M-S-l", windows W.swapDown),
    ("M-j", sendMessage Shrink),
    ("M-k", sendMessage Expand)
  ]

main :: IO ()
main =
  xmonad
    . ewmhFullscreen
    . ewmh
    . docks
    $ myConfig

myConfig =
  def
    { terminal = myTerminal,
      modMask = myModMask,
      borderWidth = myBorderWidth,
      normalBorderColor = myNormalBorderColor,
      focusedBorderColor = myFocusedBorderColor,
      workspaces = myWorkspaces,
      layoutHook = avoidStruts $ toggleLayouts Full $ layoutHook def,
      startupHook = spawn "feh --bg-fill ~/Pictures/wallpapers/wall.png"
    }
    `additionalKeysP` myKeys
