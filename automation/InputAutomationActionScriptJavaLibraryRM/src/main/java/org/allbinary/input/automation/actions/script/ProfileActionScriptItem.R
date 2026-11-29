#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

ProfileActionScriptItem.jclass <- JR.newClass("ProfileActionScriptItem", function() DefaultMutableTreeNode.jclass, function() list(ProfileActionScriptItemInterface.jclass, ActionListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, jPopupMenu = NULL), FALSE)
ProfileActionScriptItem.jcell_EDIT <- NULL
ProfileActionScriptItem.jcell_DELETE <- NULL
ProfileActionScriptItem.jcell_NEW_CONDITION <- NULL
ProfileActionScriptItem.jcell_NEW_INPUT <- NULL
ProfileActionScriptItem.jcell_NEW_OUTPUT <- NULL
ProfileActionScriptItem.jcell_NEW_COLOR_AT <- NULL
ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL <- NULL
ProfileActionScriptItem.jcell_NEW_ALWAYS <- NULL
ProfileActionScriptItem.jcell_NEW_KEY_INPUT <- NULL
ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT <- NULL
ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT <- NULL
ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT <- NULL
ProfileActionScriptItem.jclinitDone <- FALSE
ProfileActionScriptItem.jclinit <- function() {
    if (!ProfileActionScriptItem.jclinitDone) {
        ProfileActionScriptItem.jclinitDone <<- TRUE
        ProfileActionScriptItem.jcell_EDIT <<- "Edit"
        ProfileActionScriptItem.jcell_DELETE <<- "Delete"
        ProfileActionScriptItem.jcell_NEW_CONDITION <<- "New Condition"
        ProfileActionScriptItem.jcell_NEW_INPUT <<- "New Input"
        ProfileActionScriptItem.jcell_NEW_OUTPUT <<- "New Output"
        ProfileActionScriptItem.jcell_NEW_COLOR_AT <<- "Color At"
        ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL <<- "Time Interval"
        ProfileActionScriptItem.jcell_NEW_ALWAYS <<- "Always On/Off"
        ProfileActionScriptItem.jcell_NEW_KEY_INPUT <<- "Key"
        ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT <<- "Mouse"
        ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT <<- "Joystick"
        ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT <<- "Image"
    }
    invisible(NULL)
}
ProfileActionScriptItem.jstatic_EDIT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_EDIT }
ProfileActionScriptItem.jsetstatic_EDIT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_EDIT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_DELETE <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_DELETE }
ProfileActionScriptItem.jsetstatic_DELETE <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_DELETE <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_CONDITION <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_CONDITION }
ProfileActionScriptItem.jsetstatic_NEW_CONDITION <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_CONDITION <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_INPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_INPUT }
ProfileActionScriptItem.jsetstatic_NEW_INPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_INPUT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_OUTPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_OUTPUT }
ProfileActionScriptItem.jsetstatic_NEW_OUTPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_OUTPUT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_COLOR_AT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_COLOR_AT }
ProfileActionScriptItem.jsetstatic_NEW_COLOR_AT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_COLOR_AT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL }
ProfileActionScriptItem.jsetstatic_NEW_TIME_INTERVAL <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_ALWAYS <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_ALWAYS }
ProfileActionScriptItem.jsetstatic_NEW_ALWAYS <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_ALWAYS <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_KEY_INPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_KEY_INPUT }
ProfileActionScriptItem.jsetstatic_NEW_KEY_INPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_KEY_INPUT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT }
ProfileActionScriptItem.jsetstatic_NEW_MOUSE_INPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT }
ProfileActionScriptItem.jsetstatic_NEW_JOYSTICK_INPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT <<- jvalue; invisible(jvalue) }
ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT <- function() { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT }
ProfileActionScriptItem.jsetstatic_NEW_IMAGE_OUTPUT <- function(jvalue) { ProfileActionScriptItem.jclinit(); ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT <<- jvalue; invisible(jvalue) }

ProfileActionScriptItem.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ProfileActionScriptItem.jinit_2 <- function(this, label, node) {
        DefaultMutableTreeNode.jinit_1(this, label)
        ProfileActionScriptItem.jfields(this)
        JR.send(this, "jm_init_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Label: ", JR.str(label)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
ProfileActionScriptItem.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ProfileActionScriptItem.jclass); ProfileActionScriptItem.jinit_2(this, jp1, jp2); this }

ProfileActionScriptItem.jinit_1 <- function(this, label) {
        DefaultMutableTreeNode.jinit_1(this, label)
        ProfileActionScriptItem.jfields(this)
        JR.send(this, "jm_init_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Label: ", JR.str(label)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
ProfileActionScriptItem.jnew_1 <- function(jp1) { this <- JR.newObject(ProfileActionScriptItem.jclass); ProfileActionScriptItem.jinit_1(this, jp1); this }

ProfileActionScriptItem.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setJPopupMenu_1", JPopupMenu.jnew_0())
        jMenuItemEdit <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_EDIT())
        jMenuItemDelete <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_DELETE())
        JR.send(jMenuItemEdit, "jm_addActionListener_1", this)
        JR.send(jMenuItemDelete, "jm_addActionListener_1", this)
        JR.send(JR.send(this, "jm_getJPopupMenu_0"), "jm_add_1", jMenuItemEdit)
        JR.send(JR.send(this, "jm_getJPopupMenu_0"), "jm_add_1", jMenuItemDelete)
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_init_0", ProfileActionScriptItem.jvm_init_0)

ProfileActionScriptItem.jvm_process_1 <- function(this, frame) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_process_1", ProfileActionScriptItem.jvm_process_1)

ProfileActionScriptItem.jvm_getJPopupMenu_0 <- function(this) {
        return(this$jPopupMenu)
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_getJPopupMenu_0", ProfileActionScriptItem.jvm_getJPopupMenu_0)

ProfileActionScriptItem.jvm_showDialog_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_showDialog_0", ProfileActionScriptItem.jvm_showDialog_0)

ProfileActionScriptItem.jvm_actionPerformed_1 <- function(this, actionEvent) {
        if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_EDIT()) == 0) {
            JR.send(this, "jm_showDialog_0")
        }
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_actionPerformed_1", ProfileActionScriptItem.jvm_actionPerformed_1)

ProfileActionScriptItem.jvm_setJPopupMenu_1 <- function(this, jPopupMenu) {
        this$jPopupMenu <- jPopupMenu
}
JR.defineMethod(ProfileActionScriptItem.jclass, "jm_setJPopupMenu_1", ProfileActionScriptItem.jvm_setJPopupMenu_1)



