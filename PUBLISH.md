# Publish

Written by nCode for this change. Every step names the Microsoft page it follows.

## Verify in Studio

Play the app in Power Apps Studio and check each of these:

- On each tab, use New to add a row and Save to create it, then select it, change a value, and Save; confirm both changes appear in the list.
- With AppChoices empty, confirm Add starter values is visible and adds the listed choices and offer templates; with any choice present, confirm the button is hidden.
- Select the signed-in user's HR role and try changing its email or role and deleting it; confirm each action is rejected.

## Connect these SharePoint lists in Studio

This change uses lists the app is not connected to. After importing the app, open Data > Add data > SharePoint, choose the site and add each one. Until then the formulas that use them show errors:

- AuditEvents
- AppRoles
- AppUserSettings
- AppChoices
- Requisitions
- OfferLetterTemplates

## Publish the canvas app

nCode packs the app in every build to check it, but does not commit the .msapp (`canvas/dist/` is build output). Make it from this branch with pac 2.16.1: `pac canvas pack --sources canvas/src --msapp app.msapp` (https://learn.microsoft.com/en-us/power-platform/developer/cli/reference/canvas). pac says an app packed from SourceCode files must be checked by opening it for edit in Power Apps Studio once, so a person always does these steps.

1. Import it: in Power Apps go to Apps > Import app > From file (.msapp), or in Studio use File > Open > Browse (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/export-import-single-app). Microsoft documents no step that updates an existing app from a file, so an import may create a new app; remove the older copy yourself if you do not need it.
2. Allow the connections when Studio asks. If this file has a section "Connect these SharePoint lists in Studio" or "Connect these connectors and flows in Studio", do that now.
3. Open the App checker (the icon at the top right of Studio) and fix what it reports (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/accessibility-checker).
4. Save, then Publish (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/save-publish-app).
5. Share the app with the Neevsys users who need it (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/share-app).
6. Give those users access to the SharePoint site or lists too: a shared app only works when its users can use its data sources (same page).
