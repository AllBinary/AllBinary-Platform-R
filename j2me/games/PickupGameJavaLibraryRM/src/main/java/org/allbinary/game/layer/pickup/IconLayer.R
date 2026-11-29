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
# package org.allbinary.game.layer.pickup

IconLayer.jclass <- JR.newClass("IconLayer", function() AllBinaryLayer.jclass, function() list(),
    list(animationInterface = NULL), FALSE)
IconLayer.jcell_NULL_ICON_LAYER <- NULL
IconLayer.jclinitDone <- FALSE
IconLayer.jclinit <- function() {
    if (!IconLayer.jclinitDone) {
        IconLayer.jclinitDone <<- TRUE
        IconLayer.jcell_NULL_ICON_LAYER <<- IconLayer.jnew_3(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0), 0, 0)
    }
    invisible(NULL)
}
IconLayer.jstatic_NULL_ICON_LAYER <- function() { IconLayer.jclinit(); IconLayer.jcell_NULL_ICON_LAYER }
IconLayer.jsetstatic_NULL_ICON_LAYER <- function(jvalue) { IconLayer.jclinit(); IconLayer.jcell_NULL_ICON_LAYER <<- jvalue; invisible(jvalue) }

IconLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

IconLayer.jinit_3 <- function(this, animationInterface, width, height) {
        AllBinaryLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), width, height), ViewPosition.jm_getInstanceD_0())
        IconLayer.jfields(this)
        this$animationInterface <- animationInterface
    invisible(this)
}
IconLayer.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(IconLayer.jclass); IconLayer.jinit_3(this, jp1, jp2, jp3); this }

IconLayer.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, this$x, this$y)
}
JR.defineMethod(IconLayer.jclass, "jm_paint_1", IconLayer.jvm_paint_1)

IconLayer.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, this$x, this$y, this$z)
}
JR.defineMethod(IconLayer.jclass, "jm_paintThreed_1", IconLayer.jvm_paintThreed_1)

IconLayer.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(IconLayer.jclass, "jm_getAnimationInterface_0", IconLayer.jvm_getAnimationInterface_0)



