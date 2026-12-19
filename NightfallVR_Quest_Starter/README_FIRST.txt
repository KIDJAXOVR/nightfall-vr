NIGHTFALL VR — META QUEST STARTER PROJECT
=========================================

IMPORTANT:
This ZIP is a Godot project/source starter, NOT an already-built APK.
It gives you a basic OpenXR VR test room. It is not yet the complete
multiplayer horror game. Multiplayer, monster abilities, menus, and
the five-minute round system still need to be built.

WHAT YOU NEED
-------------
1. A Windows PC.
2. Godot 4.3 or newer (standard build).
3. Godot Android export templates.
4. Android SDK / build tools configured in Godot.
5. A Meta Quest headset and USB-C cable.
6. Meta Quest Developer Mode enabled on your headset/account.

OPEN THE PROJECT
----------------
1. Extract NightfallVR_Quest_Starter.zip on your PC.
2. Open Godot.
3. Choose Import.
4. Select the project.godot file inside the extracted folder.
5. Open the project.

EXPORT FOR META QUEST
---------------------
1. In Godot, open Editor > Manage Export Templates and install templates.
2. Open Editor > Editor Settings > Export > Android.
3. Set up the Android SDK, Java SDK, and debug keystore as requested
   by your Godot version.
4. Choose Project > Export.
5. Add an Android export preset.
6. Set package name to something unique, such as:
   com.yourname.nightfallvr
7. Make sure OpenXR is enabled for the Android export.
8. Export a debug APK.

INSTALL ON QUEST
----------------
Use Meta Quest Developer Hub or Android Debug Bridge (ADB):
adb install -r NightfallVR.apk

Then find the app in the Quest App Library under Unknown Sources.

TROUBLESHOOTING
---------------
- If it opens as a flat screen, confirm OpenXR is enabled and the Android
  export preset is configured for Meta Quest.
- If the headset says the app is not supported, check the Android export
  architecture and OpenXR settings for your Godot version.
- The first launch may ask for VR permissions.
- Test in a clear play area and keep the guardian boundary enabled.

CONTROLS
--------
The project includes basic left-stick movement and right-stick turning
when the controller input actions are available. Controller action-map
configuration may need adjustment for your exact Godot/OpenXR version.

This is an early prototype project, not a finished or store-ready game.
