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

MyGraphicItemEvent.jclass <- JR.newClass("MyGraphicItemEvent", function() EventObject.jclass, function() list(),
    list(), FALSE)
MyGraphicItemEvent.jclinitDone <- FALSE
MyGraphicItemEvent.jclinit <- function() {
    if (!MyGraphicItemEvent.jclinitDone) {
        MyGraphicItemEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MyGraphicItemEvent.jfields <- function(this) {
    invisible(NULL)
}

MyGraphicItemEvent.jinit_1 <- function(this, source) {
        EventObject.jinit_1(this, source)
        MyGraphicItemEvent.jfields(this)
    invisible(this)
}
MyGraphicItemEvent.jnew_1 <- function(jp1) { this <- JR.newObject(MyGraphicItemEvent.jclass); MyGraphicItemEvent.jinit_1(this, jp1); this }

MyGraphicItemEvent.jvm_getSource_0 <- function(this) {
        return(JR.sendSuper(MyGraphicItemEvent.jclass, this, "jm_getSource_0"))
}
JR.defineMethod(MyGraphicItemEvent.jclass, "jm_getSource_0", MyGraphicItemEvent.jvm_getSource_0)

MyGraphicItemEvent.jvm_toString_0 <- function(this) {
        return(JR.sendSuper(MyGraphicItemEvent.jclass, this, "jm_toString_0"))
}
JR.defineMethod(MyGraphicItemEvent.jclass, "jm_toString_0", MyGraphicItemEvent.jvm_toString_0)

MyGraphicItemEvent.jvm_getCommand_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getCommand_0"))
}
JR.defineMethod(MyGraphicItemEvent.jclass, "jm_getCommand_0", MyGraphicItemEvent.jvm_getCommand_0)

MyGraphicItemEvent.jvm_getTreeNode_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getTreeNode_0"))
}
JR.defineMethod(MyGraphicItemEvent.jclass, "jm_getTreeNode_0", MyGraphicItemEvent.jvm_getTreeNode_0)

MyGraphicItemEvent.jvm_getAngle_0 <- function(this) {
        myEventSource <- JR.send(this, "jm_getSource_0")
        return(JR.send(myEventSource, "jm_getAngle_0"))
}
JR.defineMethod(MyGraphicItemEvent.jclass, "jm_getAngle_0", MyGraphicItemEvent.jvm_getAngle_0)



