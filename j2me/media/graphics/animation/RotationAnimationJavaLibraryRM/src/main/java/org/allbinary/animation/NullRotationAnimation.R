# Generated Code Do Not Modify
# package org.allbinary.animation

NullRotationAnimation.jclass <- JR.newClass("NullRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(), FALSE)
NullRotationAnimation.jclinitDone <- FALSE
NullRotationAnimation.jclinit <- function() {
    if (!NullRotationAnimation.jclinitDone) {
        NullRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullRotationAnimation.jfields <- function(this) {
    invisible(NULL)
}

NullRotationAnimation.jinit_3 <- function(this, angleInfo, circularIndexUtil, animationBehavior) {
        RotationAnimation.jinit_3(this, angleInfo, circularIndexUtil, animationBehavior)
        NullRotationAnimation.jfields(this)
    invisible(this)
}
NullRotationAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(NullRotationAnimation.jclass); NullRotationAnimation.jinit_3(this, jp1, jp2, jp3); this }

NullRotationAnimation.jm_createTotalAngle_3 <- function(angleInfo, totalAngle, animationBehavior) {
        return(NullRotationAnimation.jnew_3(angleInfo, CircularIndexUtil.jm_createInstance_1(JR.idiv(totalAngle, JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))), animationBehavior))
}

NullRotationAnimation.jm_createQuarter_1 <- function(animationBehavior) {
        return(NullRotationAnimation.jnew_3(AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), animationBehavior))
}

NullRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullRotationAnimation.jclass, "jm_getAnimationSize_0", NullRotationAnimation.jvm_getAnimationSize_0)



