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
# package org.allbinary.graphics.j2me.workarea.tools

MouseStrings.jclass <- JR.newClass("MouseStrings", function() JObject.jclass, function() list(),
    list(MOUSE_PRESSED = NULL, MOUSE_RELEASED = NULL, MOUSE_CLICKED = NULL, MOUSE_DRAGGED = NULL, MOUSE_MOVED = NULL, MOUSE_PRESSED_LABEL = NULL, MOUSE_RELEASED_LABEL = NULL, MOUSE_CLICKED_LABEL = NULL, MOUSE_DRAGGED_LABEL = NULL, MOUSE_MOVED_LABEL = NULL), FALSE)
MouseStrings.jcell_instance <- NULL
MouseStrings.jclinitDone <- FALSE
MouseStrings.jclinit <- function() {
    if (!MouseStrings.jclinitDone) {
        MouseStrings.jclinitDone <<- TRUE
        MouseStrings.jcell_instance <<- MouseStrings.jnew_0()
    }
    invisible(NULL)
}
MouseStrings.jstatic_instance <- function() { MouseStrings.jclinit(); MouseStrings.jcell_instance }
MouseStrings.jsetstatic_instance <- function(jvalue) { MouseStrings.jclinit(); MouseStrings.jcell_instance <<- jvalue; invisible(jvalue) }

MouseStrings.jfields <- function(this) {
    this$MOUSE_PRESSED <- "mousePressed"
    this$MOUSE_RELEASED <- "mouseReleased"
    this$MOUSE_CLICKED <- "mouseClicked"
    this$MOUSE_DRAGGED <- "mouseDragged"
    this$MOUSE_MOVED <- "mouseMoved"
    this$MOUSE_PRESSED_LABEL <- JR.concat("MousePressed", JR.str(JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")))
    this$MOUSE_RELEASED_LABEL <- JR.concat("MouseReleased", JR.str(JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")))
    this$MOUSE_CLICKED_LABEL <- JR.concat("MouseClicked", JR.str(JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")))
    this$MOUSE_DRAGGED_LABEL <- JR.concat("MouseDragged", JR.str(JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")))
    this$MOUSE_MOVED_LABEL <- JR.concat("MouseMoved", JR.str(JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")))
    invisible(NULL)
}
MouseStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MouseStrings.jfields(this)
    invisible(this)
}
MouseStrings.jnew_0 <- function() { this <- JR.newObject(MouseStrings.jclass); MouseStrings.jinit_0(this); this }

MouseStrings.jm_getInstance_0 <- function() {
        return(MouseStrings.jstatic_instance())
}



