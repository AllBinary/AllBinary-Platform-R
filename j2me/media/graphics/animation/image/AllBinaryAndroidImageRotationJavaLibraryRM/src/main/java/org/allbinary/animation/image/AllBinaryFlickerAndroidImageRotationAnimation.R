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
# package org.allbinary.animation.image

AllBinaryFlickerAndroidImageRotationAnimation.jclass <- JR.newClass("AllBinaryFlickerAndroidImageRotationAnimation", function() ImageBaseRotationAnimation.jclass, function() list(),
    list(imageModifierUtil = NULL, androidImageUtil = NULL, matrix = NULL, halfWidth = 0, halfHeight = 0, increment = 0, originalImage = NULL), FALSE)
AllBinaryFlickerAndroidImageRotationAnimation.jclinitDone <- FALSE
AllBinaryFlickerAndroidImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryFlickerAndroidImageRotationAnimation.jclinitDone) {
        AllBinaryFlickerAndroidImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryFlickerAndroidImageRotationAnimation.jfields <- function(this) {
    this$imageModifierUtil <- ImageModifierUtil.jm_getInstanceOrCreate_0()
    this$androidImageUtil <- AndroidImageUtil.jm_getInstance_0()
    this$matrix <- Matrix.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryFlickerAndroidImageRotationAnimation.jinit_5 <- function(this, originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ImageBaseRotationAnimation.jinit_4(this, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryFlickerAndroidImageRotationAnimation.jfields(this)
        this$originalImage <- originalImage
        this$halfWidth <- (JR.shr(JR.send(image, "jm_getWidth_0"), 1))
        this$halfHeight <- (JR.shr(JR.send(image, "jm_getHeight_0"), 1))
        this$increment <- (JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))
    invisible(this)
}
AllBinaryFlickerAndroidImageRotationAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryFlickerAndroidImageRotationAnimation.jclass); AllBinaryFlickerAndroidImageRotationAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryFlickerAndroidImageRotationAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getBasicColorP_0")) || JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            JR.send(this$imageModifierUtil, "jm_setColor_4", this$originalImage, JR.send(this, "jm_getImage_0"), 0, basicColor)
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryFlickerAndroidImageRotationAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
        if (changed) {
            JR.send(this$matrix, "jm_setRotate_3", 0.0, this$halfWidth, this$halfHeight)
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_setBasicColorP_1", AllBinaryFlickerAndroidImageRotationAnimation.jvm_setBasicColorP_1)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        JR.send(this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_changeBasicColor_1", AllBinaryFlickerAndroidImageRotationAnimation.jvm_changeBasicColor_1)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        changed <- FALSE
        if (!JR.same(this$alphaP, alpha)) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryFlickerAndroidImageRotationAnimation.jclass, this, "jm_setAlpha_1", alpha)
        JR.send(this$imageModifierUtil, "jm_setAlpha_4", this$originalImage, JR.send(this, "jm_getImage_0"), 0, this$alphaP)
        if (changed) {
            JR.send(this$matrix, "jm_setRotate_3", 0.0, this$halfWidth, this$halfHeight)
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_setAlpha_1", AllBinaryFlickerAndroidImageRotationAnimation.jvm_setAlpha_1)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryFlickerAndroidImageRotationAnimation.jclass, this, "jm_nextRotation_0")
        JR.send(this$matrix, "jm_setRotate_3", this$increment, this$halfWidth, this$halfHeight)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_nextRotation_0", AllBinaryFlickerAndroidImageRotationAnimation.jvm_nextRotation_0)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryFlickerAndroidImageRotationAnimation.jclass, this, "jm_previousRotation_0")
        JR.send(this$matrix, "jm_setRotate_3", (JR.i32(-this$increment)), this$halfWidth, this$halfHeight)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_previousRotation_0", AllBinaryFlickerAndroidImageRotationAnimation.jvm_previousRotation_0)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_updateImage_0 <- function(this) {
        JR.send(this$androidImageUtil, "jm_rotate_4", JR.send(this, "jm_getImage_0"), this$originalImage, this$matrix, JR.get(this$imageModifierUtil, "paint"))
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_updateImage_0", AllBinaryFlickerAndroidImageRotationAnimation.jvm_updateImage_0)

AllBinaryFlickerAndroidImageRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        currentFrame <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
        newFrame <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$angleInfo, "jm_adjustAngle_1", newFrame)
        JR.send(this$matrix, "jm_setRotate_3", (JR.i32(newFrame - currentFrame)) * this$increment, this$halfWidth, this$halfHeight)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimation.jclass, "jm_setFrame_1", AllBinaryFlickerAndroidImageRotationAnimation.jvm_setFrame_1)



