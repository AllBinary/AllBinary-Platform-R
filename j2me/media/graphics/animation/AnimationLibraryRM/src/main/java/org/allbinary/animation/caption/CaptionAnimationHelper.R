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
# package org.allbinary.animation.caption

CaptionAnimationHelper.jclass <- JR.newClass("CaptionAnimationHelper", function() CaptionAnimationHelperBase.jclass, function() list(),
    list(timeHelper = NULL, textAnimation = NULL, captionAnimation = NULL, animation = NULL), FALSE)
CaptionAnimationHelper.jclinitDone <- FALSE
CaptionAnimationHelper.jclinit <- function() {
    if (!CaptionAnimationHelper.jclinitDone) {
        CaptionAnimationHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CaptionAnimationHelper.jfields <- function(this) {
    this$timeHelper <- TimeDelayHelper.jnew_1(620)
    this$textAnimation <- TextAnimation.jnew_2(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), AnimationBehavior.jm_getInstance_0())
    invisible(NULL)
    this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
}

CaptionAnimationHelper.jinit_5 <- function(this, captionAnimation, captionDx, captionDy, dx, dy) {
    CaptionAnimationHelperBase.jinit_0(this)
    CaptionAnimationHelper.jfields(this)
        this$captionAnimation <- CaptionAnimation.jnew_6(captionAnimation, this$textAnimation, captionDx, captionDy, dx, dy)
    invisible(this)
}
CaptionAnimationHelper.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(CaptionAnimationHelper.jclass); CaptionAnimationHelper.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

CaptionAnimationHelper.jvm_isShowing_0 <- function(this) {
        if (JR.same(this$animation, this$captionAnimation)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(CaptionAnimationHelper.jclass, "jm_isShowing_0", CaptionAnimationHelper.jvm_isShowing_0)

CaptionAnimationHelper.jvm_tick_0 <- function(this) {
        if (JR.send(this$timeHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        }
}
JR.defineMethod(CaptionAnimationHelper.jclass, "jm_tick_0", CaptionAnimationHelper.jvm_tick_0)

CaptionAnimationHelper.jvm_update_2 <- function(this, message, basicColor) {
        JR.send(this$textAnimation, "jm_setBasicColorP_1", basicColor)
        JR.send(this$textAnimation, "jm_setText_1", message)
        this$animation <- this$captionAnimation
        JR.send(this$timeHelper, "jm_setStartTimeTNT_0")
}
JR.defineMethod(CaptionAnimationHelper.jclass, "jm_update_2", CaptionAnimationHelper.jvm_update_2)

CaptionAnimationHelper.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$animation, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(CaptionAnimationHelper.jclass, "jm_paintXY_3", CaptionAnimationHelper.jvm_paintXY_3)



