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
# package org.allbinary.game.ai.path

BasicDirectionAIHelper.jclass <- JR.newClass("BasicDirectionAIHelper", function() JObject.jclass, function() list(),
    list(name = NULL, angleInfo = NULL), FALSE)
BasicDirectionAIHelper.jclinitDone <- FALSE
BasicDirectionAIHelper.jclinit <- function() {
    if (!BasicDirectionAIHelper.jclinitDone) {
        BasicDirectionAIHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicDirectionAIHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicDirectionAIHelper.jinit_2 <- function(this, name, angleInfo) {
    JObject.jinit_0(this)
    BasicDirectionAIHelper.jfields(this)
        this$name <- name
        this$angleInfo <- angleInfo
    invisible(this)
}
BasicDirectionAIHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicDirectionAIHelper.jclass); BasicDirectionAIHelper.jinit_2(this, jp1, jp2); this }

BasicDirectionAIHelper.jvm_turnAI_1 <- function(this, frame) {
        keyDirection <- JR.i32(-1)
        directionAngle <- JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getFrameAngle_1", frame)
        angle <- JR.send(this$angleInfo, "jm_getAngle_0")
        degrees <- Math.jm_abs_1(JR.i32(directionAngle - angle))
        if (degrees < 180) {
            if (angle > directionAngle) {
                keyDirection <- Canvas.jstatic_LEFT()
            } else if (angle < directionAngle) {
                keyDirection <- Canvas.jstatic_RIGHT()
            }
        } else {
            if (angle > directionAngle) {
                keyDirection <- Canvas.jstatic_RIGHT()
            } else if (angle < directionAngle) {
                keyDirection <- Canvas.jstatic_LEFT()
            }
        }
        return(keyDirection)
}
JR.defineMethod(BasicDirectionAIHelper.jclass, "jm_turnAI_1", BasicDirectionAIHelper.jvm_turnAI_1)

BasicDirectionAIHelper.jvm_getAIKeyPressed_1 <- function(this, frame) {
        angle <- JR.i16(JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getFrameAngle_1", JR.send(frame, "jm_intValue_0")))
        if (JR.send(this$angleInfo, "jm_getAngle_0") != angle) {
            return(JR.send(this, "jm_turnAI_1", JR.send(frame, "jm_intValue_0")))
        } else {
            return(Canvas.jstatic_UP())
        }
}
JR.defineMethod(BasicDirectionAIHelper.jclass, "jm_getAIKeyPressed_1", BasicDirectionAIHelper.jvm_getAIKeyPressed_1)

BasicDirectionAIHelper.jvm_getAIKeyPressedFromDirection_1 <- function(this, geographicMapDirectionData) {
        keyDirection <- JR.i32(-1)
        angleIncrementInfo <- JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (JR.same(geographicMapDirectionData, JR.get(directionFactory, "DOWN"))) {
            keyDirection <- JR.send(this, "jm_getAIKeyPressed_1", JR.get(angleIncrementInfo, "DOWN_FRAME"))
        } else if (JR.same(geographicMapDirectionData, JR.get(directionFactory, "UP"))) {
            keyDirection <- JR.send(this, "jm_getAIKeyPressed_1", JR.get(angleIncrementInfo, "UP_FRAME"))
        } else if (JR.same(geographicMapDirectionData, JR.get(directionFactory, "LEFT"))) {
            keyDirection <- JR.send(this, "jm_getAIKeyPressed_1", JR.get(angleIncrementInfo, "LEFT_FRAME"))
        } else if (JR.same(geographicMapDirectionData, JR.get(directionFactory, "RIGHT"))) {
            keyDirection <- JR.send(this, "jm_getAIKeyPressed_1", JR.get(angleIncrementInfo, "RIGHT_FRAME"))
        }
        return(keyDirection)
}
JR.defineMethod(BasicDirectionAIHelper.jclass, "jm_getAIKeyPressedFromDirection_1", BasicDirectionAIHelper.jvm_getAIKeyPressedFromDirection_1)

BasicDirectionAIHelper.jvm_getAngleInfoP_0 <- function(this) {
        return(this$angleInfo)
}
JR.defineMethod(BasicDirectionAIHelper.jclass, "jm_getAngleInfoP_0", BasicDirectionAIHelper.jvm_getAngleInfoP_0)

BasicDirectionAIHelper.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicDirectionAIHelper.jclass, "jm_getName_0", BasicDirectionAIHelper.jvm_getName_0)



