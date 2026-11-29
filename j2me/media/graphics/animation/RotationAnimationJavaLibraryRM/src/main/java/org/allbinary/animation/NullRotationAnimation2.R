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
# package org.allbinary.animation

NullRotationAnimation2.jclass <- JR.newClass("NullRotationAnimation2", function() NullRotationAnimation.jclass, function() list(),
    list(), FALSE)
NullRotationAnimation2.jclinitDone <- FALSE
NullRotationAnimation2.jclinit <- function() {
    if (!NullRotationAnimation2.jclinitDone) {
        NullRotationAnimation2.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullRotationAnimation2.jfields <- function(this) {
    invisible(NULL)
}

NullRotationAnimation2.jinit_0 <- function(this) {
        NullRotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), IndexedAnimationBehavior.jnew_2(1, 250))
        NullRotationAnimation2.jfields(this)
    invisible(this)
}
NullRotationAnimation2.jnew_0 <- function() { this <- JR.newObject(NullRotationAnimation2.jclass); NullRotationAnimation2.jinit_0(this); this }

NullRotationAnimation2.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(NullRotationAnimation2.jclass, "jm_paintXY_3", NullRotationAnimation2.jvm_paintXY_3)



