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

MyCanvasEvent.jclass <- JR.newClass("MyCanvasEvent", function() EventObject.jclass, function() list(),
    list(), FALSE)
MyCanvasEvent.jclinitDone <- FALSE
MyCanvasEvent.jclinit <- function() {
    if (!MyCanvasEvent.jclinitDone) {
        MyCanvasEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MyCanvasEvent.jfields <- function(this) {
    invisible(NULL)
}

MyCanvasEvent.jinit_1 <- function(this, source) {
        EventObject.jinit_1(this, source)
        MyCanvasEvent.jfields(this)
    invisible(this)
}
MyCanvasEvent.jnew_1 <- function(jp1) { this <- JR.newObject(MyCanvasEvent.jclass); MyCanvasEvent.jinit_1(this, jp1); this }

MyCanvasEvent.jvm_getSource_0 <- function(this) {
        return(JR.sendSuper(MyCanvasEvent.jclass, this, "jm_getSource_0"))
}
JR.defineMethod(MyCanvasEvent.jclass, "jm_getSource_0", MyCanvasEvent.jvm_getSource_0)

MyCanvasEvent.jvm_toString_0 <- function(this) {
        return(JR.sendSuper(MyCanvasEvent.jclass, this, "jm_toString_0"))
}
JR.defineMethod(MyCanvasEvent.jclass, "jm_toString_0", MyCanvasEvent.jvm_toString_0)

MyCanvasEvent.jvm_getCommand_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getCommand_0"))
}
JR.defineMethod(MyCanvasEvent.jclass, "jm_getCommand_0", MyCanvasEvent.jvm_getCommand_0)

MyCanvasEvent.jvm_getTreeNode_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getTreeNode_0"))
}
JR.defineMethod(MyCanvasEvent.jclass, "jm_getTreeNode_0", MyCanvasEvent.jvm_getTreeNode_0)

MyCanvasEvent.jvm_getAngle_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getAngle_0"))
}
JR.defineMethod(MyCanvasEvent.jclass, "jm_getAngle_0", MyCanvasEvent.jvm_getAngle_0)



