# Publish

Written by nCode for this change. Every step names the Microsoft page it follows.

## Verify in Studio: controls nCode could not confirm

These controls are not in the starter app or in Microsoft's sources nCode knows. Open the app in Power Apps Studio and check that each one loads and works:

- Attachments

## Publish the canvas app

The packed app is `canvas/dist/app.msapp`. pac says an app packed from SourceCode files must be checked by opening it for edit in Power Apps Studio once, so a person always does these steps.

1. Import it: in Power Apps go to Apps > Import app > From file (.msapp), or in Studio use File > Open > Browse (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/export-import-single-app). Microsoft documents no step that updates an existing app from a file, so an import may create a new app; remove the older copy yourself if you do not need it.
2. Allow the connections when Studio asks.
3. Open the App checker (the icon at the top right of Studio) and fix what it reports (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/accessibility-checker).
4. Save, then Publish (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/save-publish-app).
5. Share the app with the Neevsys users who need it (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/share-app).
6. Give those users access to the SharePoint site or lists too: a shared app only works when its users can use its data sources (same page).
