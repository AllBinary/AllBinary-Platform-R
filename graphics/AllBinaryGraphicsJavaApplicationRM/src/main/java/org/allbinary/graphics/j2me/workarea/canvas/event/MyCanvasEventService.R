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
# package org.allbinary.graphics.j2me.workarea.canvas.event

MyCanvasEventService.jclass <- JR.newClass("MyCanvasEventService", function() JObject.jclass, function() list(),
    list(), FALSE)
MyCanvasEventService.jcell_listenerList <- NULL
MyCanvasEventService.jcell_DELETE <- NULL
MyCanvasEventService.jcell_DUPLICATE <- NULL
MyCanvasEventService.jcell_SELECT <- NULL
MyCanvasEventService.jcell_ROTATE <- NULL
MyCanvasEventService.jcell_EXPLODE <- NULL
MyCanvasEventService.jcell_AUTOEXPLODE <- NULL
MyCanvasEventService.jcell_CENTER <- NULL
MyCanvasEventService.jclinitDone <- FALSE
MyCanvasEventService.jclinit <- function() {
    if (!MyCanvasEventService.jclinitDone) {
        MyCanvasEventService.jclinitDone <<- TRUE
        MyCanvasEventService.jcell_listenerList <<- EventListenerList.jnew_0()
        MyCanvasEventService.jcell_DELETE <<- "delete"
        MyCanvasEventService.jcell_DUPLICATE <<- "duplicate"
        MyCanvasEventService.jcell_SELECT <<- "select"
        MyCanvasEventService.jcell_ROTATE <<- "rotate"
        MyCanvasEventService.jcell_EXPLODE <<- "explode"
        MyCanvasEventService.jcell_AUTOEXPLODE <<- "autoExplode"
        MyCanvasEventService.jcell_CENTER <<- "center"
    }
    invisible(NULL)
}
MyCanvasEventService.jstatic_listenerList <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_listenerList }
MyCanvasEventService.jsetstatic_listenerList <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_listenerList <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_DELETE <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_DELETE }
MyCanvasEventService.jsetstatic_DELETE <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_DELETE <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_DUPLICATE <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_DUPLICATE }
MyCanvasEventService.jsetstatic_DUPLICATE <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_DUPLICATE <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_SELECT <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_SELECT }
MyCanvasEventService.jsetstatic_SELECT <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_SELECT <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_ROTATE <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_ROTATE }
MyCanvasEventService.jsetstatic_ROTATE <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_ROTATE <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_EXPLODE <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_EXPLODE }
MyCanvasEventService.jsetstatic_EXPLODE <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_EXPLODE <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_AUTOEXPLODE <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_AUTOEXPLODE }
MyCanvasEventService.jsetstatic_AUTOEXPLODE <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_AUTOEXPLODE <<- jvalue; invisible(jvalue) }
MyCanvasEventService.jstatic_CENTER <- function() { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_CENTER }
MyCanvasEventService.jsetstatic_CENTER <- function(jvalue) { MyCanvasEventService.jclinit(); MyCanvasEventService.jcell_CENTER <<- jvalue; invisible(jvalue) }

MyCanvasEventService.jfields <- function(this) {
    invisible(NULL)
}

MyCanvasEventService.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyCanvasEventService.jfields(this)
    invisible(this)
}
MyCanvasEventService.jnew_0 <- function() { this <- JR.newObject(MyCanvasEventService.jclass); MyCanvasEventService.jinit_0(this); this }

MyCanvasEventService.jm_addListener_1 <- function(listener) {
        JR.send(MyCanvasEventService.jstatic_listenerList(), "jm_add_2", (JR.className(listener)), listener)
}

MyCanvasEventService.jm_removeListener_1 <- function(listener) {
        JR.send(MyCanvasEventService.jstatic_listenerList(), "jm_remove_2", (JR.className(listener)), listener)
}

MyCanvasEventService.jm_fire_1 <- function(evt) {
        listeners <- JR.send(MyCanvasEventService.jstatic_listenerList(), "jm_getListenerList_0")
        {
            i <- 0
            while (i < JR.alength(listeners)) {
            if (JR.same(JR.aget(listeners, i), JR.className(JR.aget(listeners, JR.i32(i + 1))))) {
                if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_DELETE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_delete_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_DUPLICATE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_duplicate_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_SELECT()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_select_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_ROTATE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_rotate_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_EXPLODE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_explode_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_AUTOEXPLODE()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_autoExplode_1", evt)
                } else if (JR.send(JR.send(evt, "jm_getCommand_0"), "jm_compareTo_1", MyCanvasEventService.jstatic_CENTER()) == 0) {
                    JR.send((JR.aget(listeners, JR.i32(i + 1))), "jm_center_1", evt)
                }
            }
                i <- JR.i32(i + (2))
            }
        }
}



