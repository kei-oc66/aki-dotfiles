import Data.Map qualified as M
import Data.Monoid (mconcat)
import XMonad
import XMonad.Hooks.EwmhDesktops (ewmh, ewmhFullscreen)
import XMonad.Hooks.ManageDocks (avoidStruts, docks)
import XMonad.Hooks.ManageHelpers (doRectFloat, isDialog)
import XMonad.Layout.MultiToggle
import XMonad.Layout.MultiToggle.Instances (StdTransformers (MIRROR))
import XMonad.Layout.NoBorders
import XMonad.Layout.Spacing
import XMonad.Layout.ToggleLayouts (ToggleLayout, toggleLayouts)
import XMonad.Layout.ToggleLayouts qualified as TL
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
myNormalBorderColor = "333333"
myFocusedBorderColor = "#FFFFFF"

mySpacing = spacingWithEdge 3

mLayout = mkToggle (single MIRROR) (Tall 1 (3 / 100) (1 / 2) ||| Full)

myWorkspaces :: [String]
myWorkspaces = ["1", "2", "3", "4", "5", "6"]

myKeys :: [(String, X ())]
myKeys =
  [ ("M-d", spawn "rofi -show drun"),
    ("M-q", kill),
    ("M-S-r", spawn "xmonad --restart"),
    ("M-S-c", spawn "xmonad --recompile && xmonad --restart"),
    ("M-t", spawn myTerminal),
    ("M-b", spawn "firefox"),
    ("M-p", spawn "flameshot gui"),
    ("M-f", sendMessage (TL.Toggle "Full")),
    ("M-e", spawn "emacsclient -c"),
    ("M-h", windows W.focusUp),
    ("M-l", windows W.focusDown),
    ("M-S-h", windows W.swapUp),
    ("M-S-l", windows W.swapDown),
    ("M-j", sendMessage Shrink),
    ("M-k", sendMessage Expand),
    ("M-a", spawn "kitty --class wiremix-float -e wiremix"),
    ("M-S-b", spawn "kitty --class btop-float -e btop"),
    ("M-r", spawn "kitty --class yazi-float -e yazi"),
    ("M-C-l", spawn "xset dpms force off && betterlockscreen --lock blur"),
    ( "M-S-f",
      withFocused $ \w -> do
        floats <- gets (W.floating . windowset)
        if M.member w floats
          then withFocused $ windows . W.sink
          else withFocused $ \w' -> windows (W.float w' (W.RationalRect 0.1 0.1 0.8 0.8))
    )
  ]

myManageHook :: ManageHook
myManageHook =
  composeAll
    [ className =? "Rofi" --> doFloat,
      className =? "wiremix-float" --> doRectFloat (W.RationalRect 0.75 0.2 0.2 0.5),
      className =? "btop-float" --> doRectFloat (W.RationalRect 0.2 0.1 0.6 0.8),
      className =? "yazi-float" --> doRectFloat (W.RationalRect 0.2 0.1 0.6 0.8),
      className =? "Sxiv" --> doFloat,
      title =? "Picture-in-Picture" --> doFloat,
      isDialog --> doFloat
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
      layoutHook = avoidStruts $ toggleLayouts Full $ smartBorders $ mySpacing $ layoutHook def,
      manageHook = myManageHook <+> manageHook def,
      startupHook = spawn "feh --bg-fill ~/Pictures/wallpapers/wall7.jpg"
    }
    `additionalKeysP` myKeys
