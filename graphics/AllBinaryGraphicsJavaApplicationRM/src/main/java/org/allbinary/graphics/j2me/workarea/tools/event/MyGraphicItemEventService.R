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
# package org.allbinary.graphics.j2me.workarea.tools.event

MyGraphicItemEventService.jclass <- JR.newClass("MyGraphicItemEventService", function() JObject.jclass, function() list(),
    list(), FALSE)
MyGraphicItemEventService.jcell_listenerList <- NULL
MyGraphicItemEventService.jcell_DELETE <- NULL
MyGraphicItemEventService.jcell_DESELECT <- NULL
MyGraphicItemEventService.jcell_SELECT <- NULL
MyGraphicItemEventService.jcell_DUPLICATE <- NULL
MyGraphicItemEventService.jcell_ROTATE <- NULL
MyGraphicItemEventService.jclinitDone <- FALSE
MyGraphicItemEventService.jclinit <- function() {
    if (!MyGraphicItemEventService.jclinitDone) {
        MyGraphicItemEventService.jclinitDone <<- TRUE
        MyGraphicItemEventService.jcell_listenerList <<- EventListenerList.jnew_0()
        MyGraphicItemEventService.jcell_DELETE <<- "delete"
        MyGraphicItemEventService.jcell_DESELECT <<- "deselect"
        MyGraphicItemEventService.jcell_SELECT <<- "select"
        MyGraphicItemEventService.jcell_DUPLICATE <<- "duplicate"
        MyGraphicItemEventService.jcell_ROTATE <<- "rotate"
    }
    invisible(NULL)
}
MyGraphicItemEventService.jstatic_listenerList <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_listenerList }
MyGraphicItemEventService.jsetstatic_listenerList <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_listenerList <<- jvalue; invisible(jvalue) }
MyGraphicItemEventService.jstatic_DELETE <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DELETE }
MyGraphicItemEventService.jsetstatic_DELETE <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DELETE <<- jvalue; invisible(jvalue) }
MyGraphicItemEventService.jstatic_DESELECT <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DESELECT }
MyGraphicItemEventService.jsetstatic_DESELECT <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DESELECT <<- jvalue; invisible(jvalue) }
MyGraphicItemEventService.jstatic_SELECT <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_SELECT }
MyGraphicItemEventService.jsetstatic_SELECT <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_SELECT <<- jvalue; invisible(jvalue) }
MyGraphicItemEventService.jstatic_DUPLICATE <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DUPLICATE }
MyGraphicItemEventService.jsetstatic_DUPLICATE <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_DUPLICATE <<- jvalue; invisible(jvalue) }
MyGraphicItemEventService.jstatic_ROTATE <- function() { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_ROTATE }
MyGraphicItemEventService.jsetstatic_ROTATE <- function(jvalue) { MyGraphicItemEventService.jclinit(); MyGraphicItemEventService.jcell_ROTATE <<- jvalue; invisible(jvalue) }

MyGraphicItemEventService.jfields <- function(this) {
    invisible(NULL)
}

MyGraphicItemEventService.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyGraphicItemEventService.jfields(this)
    invisible(this)
}
MyGraphicItemEventService.jnew_0 <- function() { this <- JR.newObject(MyGraphicItemEventService.jclass); MyGraphicItemEventService.jinit_0(this); this }

MyGraphicItemEventService.jm_addListener_1 <- function(listener) {
        JR.send(MyGraphicItemEventService.jstatic_listenerList(), "jm_add_2", (JR.className(listener)), listener)
}

MyGraphicItemEventService.jm_removeListener_1 <- function(listener) {
        JR.send(MyGraphicItemEventService.jstatic_listenerList(), "jm_remove_2", (JR.className(listener)), listener)
}

MyGraphicItemEventService.jm_fire_1 <- function(evt) {
        listeners <- JR.send(MyGraphicItemEventService.jstatic_listenerList(), "jm_getListenerList_0")
        {
            i <- 0
            while (i < JR.alength(listeners)) {
            if (JR.same(JR.aget(listeners, i), JR.className(JR.aget(listeners, JR.i32(i + 1))))) {
                if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyGraphicItemEventService.jstatic_SELECT()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_highlight_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyGraphicItemEventService.jstatic_DESELECT()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_deselect_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyGraphicItemEventService.jstatic_DELETE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_delete_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyGraphicItemEventService.jstatic_DUPLICATE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_duplicate_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyGraphicItemEventService.jstatic_ROTATE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_rotate_1", evt)
                }
            }
                i <- JR.i32(i + (2))
            }
        }
}



