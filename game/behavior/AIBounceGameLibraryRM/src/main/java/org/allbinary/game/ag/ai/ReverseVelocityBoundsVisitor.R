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
# package org.allbinary.game.ag.ai

ReverseVelocityBoundsVisitor.jclass <- JR.newClass("ReverseVelocityBoundsVisitor", function() JObject.jclass, function() list(BoundsVisitorInterface.jclass),
    list(logUtil = NULL, velocityInterface = NULL, layerInterface = NULL), FALSE)
ReverseVelocityBoundsVisitor.jclinitDone <- FALSE
ReverseVelocityBoundsVisitor.jclinit <- function() {
    if (!ReverseVelocityBoundsVisitor.jclinitDone) {
        ReverseVelocityBoundsVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReverseVelocityBoundsVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ReverseVelocityBoundsVisitor.jinit_1 <- function(this, layerInterface) {
    JObject.jinit_0(this)
    ReverseVelocityBoundsVisitor.jfields(this)
        this$layerInterface <- layerInterface
        velocityInterfaceCompositeInterface <- layerInterface
        this$velocityInterface <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
    invisible(this)
}
ReverseVelocityBoundsVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(ReverseVelocityBoundsVisitor.jclass); ReverseVelocityBoundsVisitor.jinit_1(this, jp1); this }

ReverseVelocityBoundsVisitor.jvm_getX_0 <- function(this) {
        return(JR.send(this$layerInterface, "jm_getXP_0"))
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_getX_0", ReverseVelocityBoundsVisitor.jvm_getX_0)

ReverseVelocityBoundsVisitor.jvm_getY_0 <- function(this) {
        return(JR.send(this$layerInterface, "jm_getYP_0"))
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_getY_0", ReverseVelocityBoundsVisitor.jvm_getY_0)

ReverseVelocityBoundsVisitor.jvm_minX_0 <- function(this) {
        if (JR.send(JR.send(this$velocityInterface, "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0") < 0) {
            JR.send(JR.send(this$velocityInterface, "jm_getVelocityXBasicDecimalP_0"), "jm_multiplyint_1", JR.i32(-1))
        }
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_minX_0", ReverseVelocityBoundsVisitor.jvm_minX_0)

ReverseVelocityBoundsVisitor.jvm_maxX_0 <- function(this) {
        if (JR.send(JR.send(this$velocityInterface, "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0") > 0) {
            JR.send(JR.send(this$velocityInterface, "jm_getVelocityXBasicDecimalP_0"), "jm_multiplyint_1", JR.i32(-1))
        }
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_maxX_0", ReverseVelocityBoundsVisitor.jvm_maxX_0)

ReverseVelocityBoundsVisitor.jvm_minY_0 <- function(this) {
        if (JR.send(JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") < 0) {
            JR.send(JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0"), "jm_multiplyint_1", JR.i32(-1))
        }
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_minY_0", ReverseVelocityBoundsVisitor.jvm_minY_0)

ReverseVelocityBoundsVisitor.jvm_maxY_0 <- function(this) {
        if (JR.send(JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") > 0) {
            JR.send(JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0"), "jm_multiplyint_1", JR.i32(-1))
        }
}
JR.defineMethod(ReverseVelocityBoundsVisitor.jclass, "jm_maxY_0", ReverseVelocityBoundsVisitor.jvm_maxY_0)



