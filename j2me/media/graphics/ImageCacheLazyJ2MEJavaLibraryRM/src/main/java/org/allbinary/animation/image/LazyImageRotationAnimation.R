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
# package org.allbinary.animation.image

LazyImageRotationAnimation.jclass <- JR.newClass("LazyImageRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(logUtil = NULL, layoutIndex = 0, instanceId = 0, animationInterfaceFactoryInterface = NULL, NULL_INDEX_ANIMATION = NULL, animation = NULL, scaleProperties = NULL), FALSE)
LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION <- NULL
LazyImageRotationAnimation.jclinitDone <- FALSE
LazyImageRotationAnimation.jclinit <- function() {
    if (!LazyImageRotationAnimation.jclinitDone) {
        LazyImageRotationAnimation.jclinitDone <<- TRUE
        LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION <<- "setRealAnimation"
    }
    invisible(NULL)
}
LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION <- function() { LazyImageRotationAnimation.jclinit(); LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION }
LazyImageRotationAnimation.jsetstatic_SET_REAL_ANIMATION <- function(jvalue) { LazyImageRotationAnimation.jclinit(); LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION <<- jvalue; invisible(jvalue) }

LazyImageRotationAnimation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$scaleProperties <- ScaleProperties.jstatic_instance()
    invisible(NULL)
}

LazyImageRotationAnimation.jinit_5 <- function(this, layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior) {
        RotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), animationBehavior)
        LazyImageRotationAnimation.jfields(this)
        this$layoutIndex <- layoutIndex
        this$instanceId <- instanceId
        this$animationInterfaceFactoryInterface <- animationInterfaceFactoryInterface
        imageCache <- ImageCacheFactory.jm_getInstance_0()
        JR.send(imageCache, "jm_add_1", this)
        this$scaleProperties <- scaleProperties
        this$NULL_INDEX_ANIMATION <- JR.send(NullRotationAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        invisible(NULL)
        this$animation <- LazyImageRotationAnimation_ActualRotationAnimation.jnew_1(this)
    invisible(this)
}
LazyImageRotationAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(LazyImageRotationAnimation.jclass); LazyImageRotationAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

LazyImageRotationAnimation.jvm_setRealAnimation_0 <- function(this) {
        jcaught1 <- tryCatch({
            animation <- this$animation
            JR.send(this$animationInterfaceFactoryInterface, "jm_setInitialScale_1", this$scaleProperties)
            this$animation <- JR.send(this$animationInterfaceFactoryInterface, "jm_getInstance_1", this$instanceId)
            JR.send(this$animation, "jm_setState_1", animation)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION(), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setRealAnimation_0", LazyImageRotationAnimation.jvm_setRealAnimation_0)

LazyImageRotationAnimation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
        JR.send(this$animation, "jm_setScale_2", scaleX, scaleY)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setScale_2", LazyImageRotationAnimation.jvm_setScale_2)

LazyImageRotationAnimation.jvm_getAnimationBehavior_0 <- function(this) {
        return(JR.send(this$animation, "jm_getAnimationBehavior_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getAnimationBehavior_0", LazyImageRotationAnimation.jvm_getAnimationBehavior_0)

LazyImageRotationAnimation.jvm_set_1 <- function(this, gl) {
        JR.send(this$animation, "jm_set_1", gl)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_set_1", LazyImageRotationAnimation.jvm_set_1)

LazyImageRotationAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        JR.send(this$animation, "jm_setAlpha_1", alpha)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setAlpha_1", LazyImageRotationAnimation.jvm_setAlpha_1)

LazyImageRotationAnimation.jvm_setDx_1 <- function(this, dx) {
        JR.send(this$animation, "jm_setDx_1", dx)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setDx_1", LazyImageRotationAnimation.jvm_setDx_1)

LazyImageRotationAnimation.jvm_setDy_1 <- function(this, dy) {
        JR.send(this$animation, "jm_setDy_1", dy)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setDy_1", LazyImageRotationAnimation.jvm_setDy_1)

LazyImageRotationAnimation.jvm_setMaxScale_2 <- function(this, maxScaleX, maxScaleY) {
        JR.send(this$animation, "jm_setMaxScale_2", maxScaleX, maxScaleY)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setMaxScale_2", LazyImageRotationAnimation.jvm_setMaxScale_2)

LazyImageRotationAnimation.jvm_nextRotation_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_nextRotation_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_nextRotation_0", LazyImageRotationAnimation.jvm_nextRotation_0)

LazyImageRotationAnimation.jvm_previousRotation_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_previousRotation_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_previousRotation_0", LazyImageRotationAnimation.jvm_previousRotation_0)

LazyImageRotationAnimation.jvm_nextRotationX_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_nextRotationX_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_nextRotationX_0", LazyImageRotationAnimation.jvm_nextRotationX_0)

LazyImageRotationAnimation.jvm_previousRotationX_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_previousRotationX_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_previousRotationX_0", LazyImageRotationAnimation.jvm_previousRotationX_0)

LazyImageRotationAnimation.jvm_nextRotationZ_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_nextRotationZ_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_nextRotationZ_0", LazyImageRotationAnimation.jvm_nextRotationZ_0)

LazyImageRotationAnimation.jvm_previousRotationZ_0 <- function(this) {
        rotationAnimation <- (this$animation)
        JR.send(rotationAnimation, "jm_previousRotationZ_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_previousRotationZ_0", LazyImageRotationAnimation.jvm_previousRotationZ_0)

LazyImageRotationAnimation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        JR.send(this$animation, "jm_changeBasicColor_1", basicColor)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_changeBasicColor_1", LazyImageRotationAnimation.jvm_changeBasicColor_1)

LazyImageRotationAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.send(this$animation, "jm_getBasicColorP_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getBasicColorP_0", LazyImageRotationAnimation.jvm_getBasicColorP_0)

LazyImageRotationAnimation.jvm_getChangeBasicColor_0 <- function(this) {
        return(JR.send(this$animation, "jm_getChangeBasicColor_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getChangeBasicColor_0", LazyImageRotationAnimation.jvm_getChangeBasicColor_0)

LazyImageRotationAnimation.jvm_getChangeColor_0 <- function(this) {
        return(JR.send(this$animation, "jm_getChangeColor_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getChangeColor_0", LazyImageRotationAnimation.jvm_getChangeColor_0)

LazyImageRotationAnimation.jvm_getColor_0 <- function(this) {
        return(JR.send(this$animation, "jm_getColor_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getColor_0", LazyImageRotationAnimation.jvm_getColor_0)

LazyImageRotationAnimation.jvm_getDx_0 <- function(this) {
        return(JR.send(this$animation, "jm_getDx_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getDx_0", LazyImageRotationAnimation.jvm_getDx_0)

LazyImageRotationAnimation.jvm_getDy_0 <- function(this) {
        return(JR.send(this$animation, "jm_getDy_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getDy_0", LazyImageRotationAnimation.jvm_getDy_0)

LazyImageRotationAnimation.jvm_isThreed_0 <- function(this) {
        return(JR.send(this$animation, "jm_isThreed_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_isThreed_0", LazyImageRotationAnimation.jvm_isThreed_0)

LazyImageRotationAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$animation, "jm_nextFrame_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_nextFrame_0", LazyImageRotationAnimation.jvm_nextFrame_0)

LazyImageRotationAnimation.jvm_reset_0 <- function(this) {
        JR.send(this$animation, "jm_reset_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_reset_0", LazyImageRotationAnimation.jvm_reset_0)

LazyImageRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$animation, "jm_setFrame_1", index)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setFrame_1", LazyImageRotationAnimation.jvm_setFrame_1)

LazyImageRotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$animation, "jm_getFrame_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getFrame_0", LazyImageRotationAnimation.jvm_getFrame_0)

LazyImageRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this$animation, "jm_getAnimationSize_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getAnimationSize_0", LazyImageRotationAnimation.jvm_getAnimationSize_0)

LazyImageRotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$animation, "jm_getSize_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getSize_0", LazyImageRotationAnimation.jvm_getSize_0)

LazyImageRotationAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$animation, "jm_previousFrame_0")
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_previousFrame_0", LazyImageRotationAnimation.jvm_previousFrame_0)

LazyImageRotationAnimation.jvm_isLastFrame_0 <- function(this) {
        return(JR.send(this$animation, "jm_isLastFrame_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_isLastFrame_0", LazyImageRotationAnimation.jvm_isLastFrame_0)

LazyImageRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
        JR.send(this$animation, "jm_setSequence_1", sequence)
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_setSequence_1", LazyImageRotationAnimation.jvm_setSequence_1)

LazyImageRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(JR.send(this$animation, "jm_getSequence_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getSequence_0", LazyImageRotationAnimation.jvm_getSequence_0)

LazyImageRotationAnimation.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$animation, "jm_getWidth_0"))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_getWidth_0", LazyImageRotationAnimation.jvm_getWidth_0)

LazyImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        jcaught1 <- tryCatch({
            JR.send(this$animation, "jm_paintXY_3", graphics, x, y)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_paintXY_3", LazyImageRotationAnimation.jvm_paintXY_3)

LazyImageRotationAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        jcaught1 <- tryCatch({
            JR.send(this$animation, "jm_paintThreedXYZ_4", graphics, x, y, z)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_paintThreedXYZ_4", LazyImageRotationAnimation.jvm_paintThreedXYZ_4)

LazyImageRotationAnimation.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        image <- JR.send(this$animationInterfaceFactoryInterface, "jm_getImage_0")
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(LazyImageRotationAnimation.jclass, this, "jm_toString_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.send(image, "jm_getName_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_appendint_1", JR.send(image, "jm_getWidth_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_appendint_1", JR.send(image, "jm_getHeight_0"))))
}
JR.defineMethod(LazyImageRotationAnimation.jclass, "jm_toString_0", LazyImageRotationAnimation.jvm_toString_0)

LazyImageRotationAnimation_ActualRotationAnimation.jclass <- JR.newClass("LazyImageRotationAnimation_ActualRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(lazyImageRotationAnimation = NULL, index = 0), FALSE)
LazyImageRotationAnimation_ActualRotationAnimation.jclinitDone <- FALSE
LazyImageRotationAnimation_ActualRotationAnimation.jclinit <- function() {
    if (!LazyImageRotationAnimation_ActualRotationAnimation.jclinitDone) {
        LazyImageRotationAnimation_ActualRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LazyImageRotationAnimation_ActualRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LazyImageRotationAnimation_ActualRotationAnimation.jinit_1 <- function(this, lazyImageRotationAnimation) {
                RotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), this$animationBehavior)
                LazyImageRotationAnimation_ActualRotationAnimation.jfields(this)
                this$lazyImageRotationAnimation <- lazyImageRotationAnimation
            invisible(this)
}
LazyImageRotationAnimation_ActualRotationAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(LazyImageRotationAnimation_ActualRotationAnimation.jclass); LazyImageRotationAnimation_ActualRotationAnimation.jinit_1(this, jp1); this }

LazyImageRotationAnimation_ActualRotationAnimation.jvm_setFrame_1 <- function(this, index) {
                this$index <- index
}
JR.defineMethod(LazyImageRotationAnimation_ActualRotationAnimation.jclass, "jm_setFrame_1", LazyImageRotationAnimation_ActualRotationAnimation.jvm_setFrame_1)

LazyImageRotationAnimation_ActualRotationAnimation.jvm_getFrame_0 <- function(this) {
                return(this$index)
}
JR.defineMethod(LazyImageRotationAnimation_ActualRotationAnimation.jclass, "jm_getFrame_0", LazyImageRotationAnimation_ActualRotationAnimation.jvm_getFrame_0)

LazyImageRotationAnimation_ActualRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
                jcaught1 <- tryCatch({
                    JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_insertFirst_1", this)
                    JR.set(this$lazyImageRotationAnimation, "animation", JR.get(this$lazyImageRotationAnimation, "NULL_INDEX_ANIMATION"))
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    logUtil <- LogUtil.jm_getInstance_0()
                    JR.send(logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
                    } else JR.throw(jcaught1)
                }
}
JR.defineMethod(LazyImageRotationAnimation_ActualRotationAnimation.jclass, "jm_paintXY_3", LazyImageRotationAnimation_ActualRotationAnimation.jvm_paintXY_3)

LazyImageRotationAnimation_ActualRotationAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
                jcaught1 <- tryCatch({
                    JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_insertFirst_1", this)
                    JR.set(this$lazyImageRotationAnimation, "animation", JR.get(this$lazyImageRotationAnimation, "NULL_INDEX_ANIMATION"))
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    logUtil <- LogUtil.jm_getInstance_0()
                    JR.send(logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
                    } else JR.throw(jcaught1)
                }
}
JR.defineMethod(LazyImageRotationAnimation_ActualRotationAnimation.jclass, "jm_paintThreedXYZ_4", LazyImageRotationAnimation_ActualRotationAnimation.jvm_paintThreedXYZ_4)




