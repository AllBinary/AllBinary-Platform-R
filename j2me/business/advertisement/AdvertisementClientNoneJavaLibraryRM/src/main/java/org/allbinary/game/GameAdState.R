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
# package org.allbinary.game

GameAdState.jclass <- JR.newClass("GameAdState", function() GameAdStateBase.jclass, function() list(VirtualKeyboardEventListenerInterface.jclass),
    list(), FALSE)
GameAdState.jclinitDone <- FALSE
GameAdState.jclinit <- function() {
    if (!GameAdState.jclinitDone) {
        GameAdState.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameAdState.jfields <- function(this) {
    invisible(NULL)
}

GameAdState.jinit_1 <- function(this, adConfiguration) {
        GameAdStateBase.jinit_1(this, adConfiguration)
        GameAdState.jfields(this)
        JR.send(VirtualKeyboardEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
GameAdState.jnew_1 <- function(jp1) { this <- JR.newObject(GameAdState.jclass); GameAdState.jinit_1(this, jp1); this }

GameAdState.jvm_onVirtualKeyboardEvent_1 <- function(this, virtualKeyboardEvent) {
}
JR.defineMethod(GameAdState.jclass, "jm_onVirtualKeyboardEvent_1", GameAdState.jvm_onVirtualKeyboardEvent_1)

GameAdState.jvm_onEvent_1 <- function(this, eventObject) {
        JR.sendSuper(GameAdState.jclass, this, "jm_onEvent_1", eventObject)
}
JR.defineMethod(GameAdState.jclass, "jm_onEvent_1", GameAdState.jvm_onEvent_1)



