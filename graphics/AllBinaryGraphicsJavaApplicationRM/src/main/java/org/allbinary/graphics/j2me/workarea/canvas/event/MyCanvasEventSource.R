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

MyCanvasEventSource.jclass <- JR.newClass("MyCanvasEventSource", function() JObject.jclass, function() list(),
    list(command = NULL, treeNode = NULL, angle = 0), FALSE)
MyCanvasEventSource.jclinitDone <- FALSE
MyCanvasEventSource.jclinit <- function() {
    if (!MyCanvasEventSource.jclinitDone) {
        MyCanvasEventSource.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MyCanvasEventSource.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$angle <- 0
    invisible(NULL)
}

MyCanvasEventSource.jinit_2 <- function(this, command, treeNode) {
    JObject.jinit_0(this)
    MyCanvasEventSource.jfields(this)
        this$command <- command
        this$treeNode <- treeNode
    invisible(this)
}
MyCanvasEventSource.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MyCanvasEventSource.jclass); MyCanvasEventSource.jinit_2(this, jp1, jp2); this }

MyCanvasEventSource.jinit_3 <- function(this, command, angle, treeNode) {
    JObject.jinit_0(this)
    MyCanvasEventSource.jfields(this)
        this$command <- command
        this$treeNode <- treeNode
        JR.send(this, "jm_setAngle_1", angle)
    invisible(this)
}
MyCanvasEventSource.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MyCanvasEventSource.jclass); MyCanvasEventSource.jinit_3(this, jp1, jp2, jp3); this }

MyCanvasEventSource.jvm_getCommand_0 <- function(this) {
        return(this$command)
}
JR.defineMethod(MyCanvasEventSource.jclass, "jm_getCommand_0", MyCanvasEventSource.jvm_getCommand_0)

MyCanvasEventSource.jvm_getTreeNode_0 <- function(this) {
        return(this$treeNode)
}
JR.defineMethod(MyCanvasEventSource.jclass, "jm_getTreeNode_0", MyCanvasEventSource.jvm_getTreeNode_0)

MyCanvasEventSource.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(MyCanvasEventSource.jclass, "jm_getAngle_0", MyCanvasEventSource.jvm_getAngle_0)

MyCanvasEventSource.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(MyCanvasEventSource.jclass, "jm_setAngle_1", MyCanvasEventSource.jvm_setAngle_1)



