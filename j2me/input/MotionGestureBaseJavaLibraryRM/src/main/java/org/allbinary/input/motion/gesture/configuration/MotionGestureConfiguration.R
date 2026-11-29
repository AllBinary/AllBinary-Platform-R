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
# package org.allbinary.input.motion.gesture.configuration

MotionGestureConfiguration.jclass <- JR.newClass("MotionGestureConfiguration", function() JObject.jclass, function() list(),
    list(diagonalMotionGestureAllowed = FALSE, diagonalTolerance = 0, minimumMotionGesture = 0, button = NULL, color = NULL, executingActions = FALSE, mouseButtonMask = 0, activeCommands = NULL), FALSE)
MotionGestureConfiguration.jclinitDone <- FALSE
MotionGestureConfiguration.jclinit <- function() {
    if (!MotionGestureConfiguration.jclinitDone) {
        MotionGestureConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionGestureConfiguration.jfields <- function(this) {
    this$diagonalMotionGestureAllowed <- TRUE
    this$diagonalTolerance <- 7
    this$minimumMotionGesture <- 9
    this$button <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$color <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLUE")
    this$executingActions <- TRUE
    this$mouseButtonMask <- 0
    this$activeCommands <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

MotionGestureConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionGestureConfiguration.jfields(this)
    invisible(this)
}
MotionGestureConfiguration.jnew_0 <- function() { this <- JR.newObject(MotionGestureConfiguration.jclass); MotionGestureConfiguration.jinit_0(this); this }

MotionGestureConfiguration.jvm_addMotionGestureAction_2 <- function(this, list, commandAction) {
        JR.send(this$activeCommands, "jm_add_1", MotionGestureToMotionGestureActionAssociation.jnew_2(list, commandAction))
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_addMotionGestureAction_2", MotionGestureConfiguration.jvm_addMotionGestureAction_2)

MotionGestureConfiguration.jvm_clearMotionGestureAction_0 <- function(this) {
        JR.send(this$activeCommands, "jm_clear_0")
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_clearMotionGestureAction_0", MotionGestureConfiguration.jvm_clearMotionGestureAction_0)

MotionGestureConfiguration.jvm_getAssociateCommandActionsList_0 <- function(this) {
        return(this$activeCommands)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getAssociateCommandActionsList_0", MotionGestureConfiguration.jvm_getAssociateCommandActionsList_0)

MotionGestureConfiguration.jvm_isDiagonalMotionGestureAllowed_0 <- function(this) {
        return(this$diagonalMotionGestureAllowed)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_isDiagonalMotionGestureAllowed_0", MotionGestureConfiguration.jvm_isDiagonalMotionGestureAllowed_0)

MotionGestureConfiguration.jvm_isExecutingActionsAllowed_0 <- function(this) {
        return(this$executingActions)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_isExecutingActionsAllowed_0", MotionGestureConfiguration.jvm_isExecutingActionsAllowed_0)

MotionGestureConfiguration.jvm_setExecutingActionsAllowed_1 <- function(this, executingActionAllowed) {
        this$executingActions <- executingActionAllowed
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setExecutingActionsAllowed_1", MotionGestureConfiguration.jvm_setExecutingActionsAllowed_1)

MotionGestureConfiguration.jvm_setDiagonalMotionGestureAllowed_1 <- function(this, diagonalMotionGestureAllowed) {
        this$diagonalMotionGestureAllowed <- diagonalMotionGestureAllowed
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setDiagonalMotionGestureAllowed_1", MotionGestureConfiguration.jvm_setDiagonalMotionGestureAllowed_1)

MotionGestureConfiguration.jvm_getDiagonalTolerance_0 <- function(this) {
        return(this$diagonalTolerance)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getDiagonalTolerance_0", MotionGestureConfiguration.jvm_getDiagonalTolerance_0)

MotionGestureConfiguration.jvm_setDiagonalTolerance_1 <- function(this, diagonalTolerance) {
        this$diagonalTolerance <- diagonalTolerance
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setDiagonalTolerance_1", MotionGestureConfiguration.jvm_setDiagonalTolerance_1)

MotionGestureConfiguration.jvm_getMinimumMotionGesture_0 <- function(this) {
        return(this$minimumMotionGesture)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getMinimumMotionGesture_0", MotionGestureConfiguration.jvm_getMinimumMotionGesture_0)

MotionGestureConfiguration.jvm_setMinimumMotionGesture_1 <- function(this, minimumMotionGesture) {
        this$minimumMotionGesture <- minimumMotionGesture
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setMinimumMotionGesture_1", MotionGestureConfiguration.jvm_setMinimumMotionGesture_1)

MotionGestureConfiguration.jvm_getButton_0 <- function(this) {
        return(this$button)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getButton_0", MotionGestureConfiguration.jvm_getButton_0)

MotionGestureConfiguration.jvm_setButton_1 <- function(this, button) {
        this$button <- button
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setButton_1", MotionGestureConfiguration.jvm_setButton_1)

MotionGestureConfiguration.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getColor_0", MotionGestureConfiguration.jvm_getColor_0)

MotionGestureConfiguration.jvm_setColor_1 <- function(this, color) {
        this$color <- color
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setColor_1", MotionGestureConfiguration.jvm_setColor_1)

MotionGestureConfiguration.jvm_getMouseButtonMask_0 <- function(this) {
        return(this$mouseButtonMask)
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_getMouseButtonMask_0", MotionGestureConfiguration.jvm_getMouseButtonMask_0)

MotionGestureConfiguration.jvm_setMouseButtonMask_1 <- function(this, mouseButtonMask) {
        this$mouseButtonMask <- mouseButtonMask
}
JR.defineMethod(MotionGestureConfiguration.jclass, "jm_setMouseButtonMask_1", MotionGestureConfiguration.jvm_setMouseButtonMask_1)



