//@ pragma UseQApplication
pragma ComponentBehavior: Bound

import Quickshell

import qs.modules.bar

// NOTE What to do tomorrow
//  1. move the icons to a especific component to be reused!
//  2. Finish the Popup menu, is missing both sound and bright control, make wifi transition and such, and done
//  3. Hide Top Bar whenever necessary, unless on the first Workspace
//  4. Remove Dock i will not use it!
//  5. Do notifications <- final stuff
//  6. confirmation modal too!

ShellRoot {
    id: root
    property var visibility: true

    Variants {
        model: Quickshell.screens
        Bar {
            visible: root.visibility
        }
    }
}
