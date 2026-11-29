# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

TopViewGameLayerBehavior.jclass <- JR.newClass("TopViewGameLayerBehavior", function() GameLayerBehavior.jclass, function() list(),
    list(maxGravityActionIndex = 0, isJumpAction = FALSE, isJumpOver = FALSE, isFallingWithoutJumpAttempt = FALSE, gravityActionIndex = 0), FALSE)
TopViewGameLayerBehavior.jclinitDone <- FALSE
TopViewGameLayerBehavior.jclinit <- function() {
    if (!TopViewGameLayerBehavior.jclinitDone) {
        TopViewGameLayerBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopViewGameLayerBehavior.jfields <- function(this) {
    invisible(NULL)
    this$isJumpAction <- TRUE
    this$isJumpOver <- FALSE
    this$isFallingWithoutJumpAttempt <- FALSE
    this$gravityActionIndex <- 0
    invisible(NULL)
}

TopViewGameLayerBehavior.jinit_1 <- function(this, maxGravityActionIndex) {
    GameLayerBehavior.jinit_0(this)
    TopViewGameLayerBehavior.jfields(this)
        this$maxGravityActionIndex <- maxGravityActionIndex
    invisible(this)
}
TopViewGameLayerBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(TopViewGameLayerBehavior.jclass); TopViewGameLayerBehavior.jinit_1(this, jp1); this }

TopViewGameLayerBehavior.jvm_gravity_0 <- function(this) {
        if (this$gravityActionIndex == 0) {
            this$gravityActionIndex <- JR.i32(this$gravityActionIndex + 1)
            this$isFallingWithoutJumpAttempt <- TRUE
        }
}
JR.defineMethod(TopViewGameLayerBehavior.jclass, "jm_gravity_0", TopViewGameLayerBehavior.jvm_gravity_0)

TopViewGameLayerBehavior.jvm_land_1 <- function(this, velocityProperties) {
        JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_setint_1", 0)
        JR.send(this, "jm_landReset_0")
}
JR.defineMethod(TopViewGameLayerBehavior.jclass, "jm_land_1", TopViewGameLayerBehavior.jvm_land_1)

TopViewGameLayerBehavior.jvm_landReset_0 <- function(this) {
        this$gravityActionIndex <- 0
        this$isFallingWithoutJumpAttempt <- FALSE
        this$isJumpAction <- TRUE
        this$isJumpOver <- FALSE
}
JR.defineMethod(TopViewGameLayerBehavior.jclass, "jm_landReset_0", TopViewGameLayerBehavior.jvm_landReset_0)

TopViewGameLayerBehavior.jvm_up_4 <- function(this, velocityProperties, acceleration, jumpBehavior, accelerationMultiplier) {
        if (!this$isJumpOver) {
            if (this$gravityActionIndex < this$maxGravityActionIndex) {
                acceleration2 <- JR.imul(JR.i32(-JR.send(acceleration, "jm_getForward_0")), accelerationMultiplier)
                JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_addint_1", acceleration2)
                JR.send(velocityProperties, "jm_limitXYToForwardAndReverseMaxVelocity_0")
                this$gravityActionIndex <- JR.i32(this$gravityActionIndex + 1)
            } else {
                invisible(NULL)
            }
        } else {
            invisible(NULL)
        }
        if (this$isJumpAction) {
            JR.send(jumpBehavior, "jm_process_0")
            this$isJumpAction <- FALSE
        }
}
JR.defineMethod(TopViewGameLayerBehavior.jclass, "jm_up_4", TopViewGameLayerBehavior.jvm_up_4)

TopViewGameLayerBehavior.jvm_inputFrames_1 <- function(this, velocityProperties) {
        if (this$gravityActionIndex > 0 && JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") > 0) {
            this$isJumpOver <- TRUE
        }
}
JR.defineMethod(TopViewGameLayerBehavior.jclass, "jm_inputFrames_1", TopViewGameLayerBehavior.jvm_inputFrames_1)



