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
# package org.allbinary.game.displayable.canvas

PopupCommandFormInputProcessor.jclass <- JR.newClass("PopupCommandFormInputProcessor", function() CommandFormInputProcessor.jclass, function() list(),
    list(), FALSE)
PopupCommandFormInputProcessor.jclinitDone <- FALSE
PopupCommandFormInputProcessor.jclinit <- function() {
    if (!PopupCommandFormInputProcessor.jclinitDone) {
        PopupCommandFormInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PopupCommandFormInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

PopupCommandFormInputProcessor.jinit_5 <- function(this, gameKeyEventList, playerInputId, gameCanvas, form, popupMenuInputProcessor) {
        CommandFormInputProcessor.jinit_4(this, gameKeyEventList, playerInputId, gameCanvas, form)
        PopupCommandFormInputProcessor.jfields(this)
    invisible(this)
}
PopupCommandFormInputProcessor.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(PopupCommandFormInputProcessor.jclass); PopupCommandFormInputProcessor.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

PopupCommandFormInputProcessor.jvm_processInput_1 <- function(this, key) {
        return(JR.sendSuper(PopupCommandFormInputProcessor.jclass, this, "jm_processInput_1", key))
}
JR.defineMethod(PopupCommandFormInputProcessor.jclass, "jm_processInput_1", PopupCommandFormInputProcessor.jvm_processInput_1)

PopupCommandFormInputProcessor.jvm_processMotionInput_1 <- function(this, motionGestureEvent) {
        JR.sendSuper(PopupCommandFormInputProcessor.jclass, this, "jm_processMotionInput_1", motionGestureEvent)
}
JR.defineMethod(PopupCommandFormInputProcessor.jclass, "jm_processMotionInput_1", PopupCommandFormInputProcessor.jvm_processMotionInput_1)



