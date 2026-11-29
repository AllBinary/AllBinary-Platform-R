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
# package org.allbinary.game.input

TextNotificationUtil.jclass <- JR.newClass("TextNotificationUtil", function() JObject.jclass, function() list(),
    list(TWO = NULL, FALSE_ = NULL, gameNotificationEventHandler = NULL), FALSE)
TextNotificationUtil.jcell_instance <- NULL
TextNotificationUtil.jclinitDone <- FALSE
TextNotificationUtil.jclinit <- function() {
    if (!TextNotificationUtil.jclinitDone) {
        TextNotificationUtil.jclinitDone <<- TRUE
        TextNotificationUtil.jcell_instance <<- TextNotificationUtil.jnew_0()
    }
    invisible(NULL)
}
TextNotificationUtil.jstatic_instance <- function() { TextNotificationUtil.jclinit(); TextNotificationUtil.jcell_instance }
TextNotificationUtil.jsetstatic_instance <- function(jvalue) { TextNotificationUtil.jclinit(); TextNotificationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TextNotificationUtil.jfields <- function(this) {
    this$TWO <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2)
    this$FALSE_ <- JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_")
    this$gameNotificationEventHandler <- GameNotificationEventHandler.jm_getInstance_0()
    invisible(NULL)
}
TextNotificationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TextNotificationUtil.jfields(this)
    invisible(this)
}
TextNotificationUtil.jnew_0 <- function() { this <- JR.newObject(TextNotificationUtil.jclass); TextNotificationUtil.jinit_0(this); this }

TextNotificationUtil.jm_getInstance_0 <- function() {
        return(TextNotificationUtil.jstatic_instance())
}

TextNotificationUtil.jvm_fireError_1 <- function(this, message) {
        JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", ErrorSound.jm_getInstance_0())
        JR.send(this, "jm_fire_1", message)
}
JR.defineMethod(TextNotificationUtil.jclass, "jm_fireError_1", TextNotificationUtil.jvm_fireError_1)

TextNotificationUtil.jvm_fireNew_1 <- function(this, message) {
        JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
        JR.send(this, "jm_fire_1", message)
}
JR.defineMethod(TextNotificationUtil.jclass, "jm_fireNew_1", TextNotificationUtil.jvm_fireNew_1)

TextNotificationUtil.jvm_fireSuccess_1 <- function(this, message) {
        JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
        JR.send(this, "jm_fire_1", message)
}
JR.defineMethod(TextNotificationUtil.jclass, "jm_fireSuccess_1", TextNotificationUtil.jvm_fireSuccess_1)

TextNotificationUtil.jvm_fire_1 <- function(this, message) {
        gameNotificationEvent <- GameNotificationEvent.jnew_5(this, message, this$TWO, JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), this$FALSE_)
        JR.send(this$gameNotificationEventHandler, "jm_fireEvent_1", gameNotificationEvent)
}
JR.defineMethod(TextNotificationUtil.jclass, "jm_fire_1", TextNotificationUtil.jvm_fire_1)



