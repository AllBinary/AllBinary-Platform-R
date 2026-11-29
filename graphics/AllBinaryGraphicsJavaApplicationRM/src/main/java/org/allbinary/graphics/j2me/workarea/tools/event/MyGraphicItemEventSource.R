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

MyGraphicItemEventSource.jclass <- JR.newClass("MyGraphicItemEventSource", function() JObject.jclass, function() list(),
    list(command = NULL, treeNode = NULL, angle = 0), FALSE)
MyGraphicItemEventSource.jclinitDone <- FALSE
MyGraphicItemEventSource.jclinit <- function() {
    if (!MyGraphicItemEventSource.jclinitDone) {
        MyGraphicItemEventSource.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MyGraphicItemEventSource.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$angle <- 0
    invisible(NULL)
}

MyGraphicItemEventSource.jinit_2 <- function(this, command, treeNode) {
    JObject.jinit_0(this)
    MyGraphicItemEventSource.jfields(this)
        this$command <- command
        this$treeNode <- treeNode
    invisible(this)
}
MyGraphicItemEventSource.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MyGraphicItemEventSource.jclass); MyGraphicItemEventSource.jinit_2(this, jp1, jp2); this }

MyGraphicItemEventSource.jinit_3 <- function(this, command, angle, treeNode) {
    JObject.jinit_0(this)
    MyGraphicItemEventSource.jfields(this)
        this$command <- command
        this$treeNode <- treeNode
        JR.send(this, "jm_setAngle_1", angle)
    invisible(this)
}
MyGraphicItemEventSource.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MyGraphicItemEventSource.jclass); MyGraphicItemEventSource.jinit_3(this, jp1, jp2, jp3); this }

MyGraphicItemEventSource.jvm_getCommand_0 <- function(this) {
        return(this$command)
}
JR.defineMethod(MyGraphicItemEventSource.jclass, "jm_getCommand_0", MyGraphicItemEventSource.jvm_getCommand_0)

MyGraphicItemEventSource.jvm_getTreeNode_0 <- function(this) {
        return(this$treeNode)
}
JR.defineMethod(MyGraphicItemEventSource.jclass, "jm_getTreeNode_0", MyGraphicItemEventSource.jvm_getTreeNode_0)

MyGraphicItemEventSource.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(MyGraphicItemEventSource.jclass, "jm_getAngle_0", MyGraphicItemEventSource.jvm_getAngle_0)

MyGraphicItemEventSource.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(MyGraphicItemEventSource.jclass, "jm_setAngle_1", MyGraphicItemEventSource.jvm_setAngle_1)



