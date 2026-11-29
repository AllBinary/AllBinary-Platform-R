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
# package org.allbinary.input.automation.actions.script.condition.processors.input

KeyboardActionScriptInputData.jclass <- JR.newClass("KeyboardActionScriptInputData", function() JObject.jclass, function() list(),
    list(), FALSE)
KeyboardActionScriptInputData.jcell_NAME <- NULL
KeyboardActionScriptInputData.jcell_KEY <- NULL
KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS <- NULL
KeyboardActionScriptInputData.jcell_PRESS <- NULL
KeyboardActionScriptInputData.jcell_RELEASE <- NULL
KeyboardActionScriptInputData.jclinitDone <- FALSE
KeyboardActionScriptInputData.jclinit <- function() {
    if (!KeyboardActionScriptInputData.jclinitDone) {
        KeyboardActionScriptInputData.jclinitDone <<- TRUE
        KeyboardActionScriptInputData.jcell_NAME <<- "KEY_ACTION_INPUT_NAME"
        KeyboardActionScriptInputData.jcell_KEY <<- "KEY_ACTION_INPUT_KEY"
        KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS <<- "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
        KeyboardActionScriptInputData.jcell_PRESS <<- "KEY_ACTION_INPUT_PRESS"
        KeyboardActionScriptInputData.jcell_RELEASE <<- "KEY_ACTION_INPUT_RELEASE"
    }
    invisible(NULL)
}
KeyboardActionScriptInputData.jstatic_NAME <- function() { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_NAME }
KeyboardActionScriptInputData.jsetstatic_NAME <- function(jvalue) { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_NAME <<- jvalue; invisible(jvalue) }
KeyboardActionScriptInputData.jstatic_KEY <- function() { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_KEY }
KeyboardActionScriptInputData.jsetstatic_KEY <- function(jvalue) { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_KEY <<- jvalue; invisible(jvalue) }
KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS <- function() { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS }
KeyboardActionScriptInputData.jsetstatic_DELAY_BETWEEN_KEYS <- function(jvalue) { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS <<- jvalue; invisible(jvalue) }
KeyboardActionScriptInputData.jstatic_PRESS <- function() { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_PRESS }
KeyboardActionScriptInputData.jsetstatic_PRESS <- function(jvalue) { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_PRESS <<- jvalue; invisible(jvalue) }
KeyboardActionScriptInputData.jstatic_RELEASE <- function() { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_RELEASE }
KeyboardActionScriptInputData.jsetstatic_RELEASE <- function(jvalue) { KeyboardActionScriptInputData.jclinit(); KeyboardActionScriptInputData.jcell_RELEASE <<- jvalue; invisible(jvalue) }

KeyboardActionScriptInputData.jfields <- function(this) {
    invisible(NULL)
}

KeyboardActionScriptInputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyboardActionScriptInputData.jfields(this)
    invisible(this)
}
KeyboardActionScriptInputData.jnew_0 <- function() { this <- JR.newObject(KeyboardActionScriptInputData.jclass); KeyboardActionScriptInputData.jinit_0(this); this }



