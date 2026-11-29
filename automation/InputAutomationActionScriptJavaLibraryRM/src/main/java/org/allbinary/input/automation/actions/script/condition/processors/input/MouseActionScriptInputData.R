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

MouseActionScriptInputData.jclass <- JR.newClass("MouseActionScriptInputData", function() JObject.jclass, function() list(),
    list(), FALSE)
MouseActionScriptInputData.jcell_NAME <- NULL
MouseActionScriptInputData.jcell_BUTTONS <- NULL
MouseActionScriptInputData.jcell_MOVE <- NULL
MouseActionScriptInputData.jcell_MOVE_X <- NULL
MouseActionScriptInputData.jcell_MOVE_Y <- NULL
MouseActionScriptInputData.jclinitDone <- FALSE
MouseActionScriptInputData.jclinit <- function() {
    if (!MouseActionScriptInputData.jclinitDone) {
        MouseActionScriptInputData.jclinitDone <<- TRUE
        MouseActionScriptInputData.jcell_NAME <<- "MOUSE_ACTION_INPUT_NAME"
        MouseActionScriptInputData.jcell_BUTTONS <<- "MOUSE_ACTION_INPUT_BUTTONS"
        MouseActionScriptInputData.jcell_MOVE <<- "MOUSE_ACTION_INPUT_MOVE"
        MouseActionScriptInputData.jcell_MOVE_X <<- "MOUSE_ACTION_INPUT_MOVE_X"
        MouseActionScriptInputData.jcell_MOVE_Y <<- "MOUSE_ACTION_INPUT_MOVE_Y"
    }
    invisible(NULL)
}
MouseActionScriptInputData.jstatic_NAME <- function() { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_NAME }
MouseActionScriptInputData.jsetstatic_NAME <- function(jvalue) { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_NAME <<- jvalue; invisible(jvalue) }
MouseActionScriptInputData.jstatic_BUTTONS <- function() { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_BUTTONS }
MouseActionScriptInputData.jsetstatic_BUTTONS <- function(jvalue) { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_BUTTONS <<- jvalue; invisible(jvalue) }
MouseActionScriptInputData.jstatic_MOVE <- function() { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE }
MouseActionScriptInputData.jsetstatic_MOVE <- function(jvalue) { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE <<- jvalue; invisible(jvalue) }
MouseActionScriptInputData.jstatic_MOVE_X <- function() { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE_X }
MouseActionScriptInputData.jsetstatic_MOVE_X <- function(jvalue) { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE_X <<- jvalue; invisible(jvalue) }
MouseActionScriptInputData.jstatic_MOVE_Y <- function() { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE_Y }
MouseActionScriptInputData.jsetstatic_MOVE_Y <- function(jvalue) { MouseActionScriptInputData.jclinit(); MouseActionScriptInputData.jcell_MOVE_Y <<- jvalue; invisible(jvalue) }

MouseActionScriptInputData.jfields <- function(this) {
    invisible(NULL)
}

MouseActionScriptInputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MouseActionScriptInputData.jfields(this)
    invisible(this)
}
MouseActionScriptInputData.jnew_0 <- function() { this <- JR.newObject(MouseActionScriptInputData.jclass); MouseActionScriptInputData.jinit_0(this); this }



