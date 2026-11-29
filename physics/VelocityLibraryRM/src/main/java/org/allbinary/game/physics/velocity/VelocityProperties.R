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
# package org.allbinary.game.physics.velocity

VelocityProperties.jclass <- JR.newClass("VelocityProperties", function() BasicVelocityProperties.jclass, function() list(VelocityInterface.jclass),
    list(maxForwardVelocity = 0, maxReverseVelocity = 0), FALSE)
VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES <- NULL
VelocityProperties.jclinitDone <- FALSE
VelocityProperties.jclinit <- function() {
    if (!VelocityProperties.jclinitDone) {
        VelocityProperties.jclinitDone <<- TRUE
        VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES <<- VelocityProperties.jnew_2(0, 0)
    }
    invisible(NULL)
}
VelocityProperties.jstatic_NULL_VELOCITY_PROPERTIES <- function() { VelocityProperties.jclinit(); VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES }
VelocityProperties.jsetstatic_NULL_VELOCITY_PROPERTIES <- function(jvalue) { VelocityProperties.jclinit(); VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES <<- jvalue; invisible(jvalue) }

VelocityProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VelocityProperties.jinit_2 <- function(this, maxForwardVelocity, maxReverseVelocity) {
    BasicVelocityProperties.jinit_0(this)
    VelocityProperties.jfields(this)
        JR.send(this, "jm_setMaxForwardVelocity_1", maxForwardVelocity)
        JR.send(this, "jm_setMaxReverseVelocity_1", maxReverseVelocity)
    invisible(this)
}
VelocityProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(VelocityProperties.jclass); VelocityProperties.jinit_2(this, jp1, jp2); this }

VelocityProperties.jvm_getMaxForwardVelocity_0 <- function(this) {
        return(this$maxForwardVelocity)
}
JR.defineMethod(VelocityProperties.jclass, "jm_getMaxForwardVelocity_0", VelocityProperties.jvm_getMaxForwardVelocity_0)

VelocityProperties.jvm_setMaxForwardVelocity_1 <- function(this, maxForwardVelocity) {
        this$maxForwardVelocity <- maxForwardVelocity
}
JR.defineMethod(VelocityProperties.jclass, "jm_setMaxForwardVelocity_1", VelocityProperties.jvm_setMaxForwardVelocity_1)

VelocityProperties.jvm_getMaxReverseVelocity_0 <- function(this) {
        return(this$maxReverseVelocity)
}
JR.defineMethod(VelocityProperties.jclass, "jm_getMaxReverseVelocity_0", VelocityProperties.jvm_getMaxReverseVelocity_0)

VelocityProperties.jvm_setMaxReverseVelocity_1 <- function(this, maxReverseVelocity) {
        this$maxReverseVelocity <- maxReverseVelocity
}
JR.defineMethod(VelocityProperties.jclass, "jm_setMaxReverseVelocity_1", VelocityProperties.jvm_setMaxReverseVelocity_1)

VelocityProperties.jvm_limitMaxXYForwardVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxXYVelocity_1", JR.send(this, "jm_getMaxForwardVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXYForwardVelocity_0", VelocityProperties.jvm_limitMaxXYForwardVelocity_0)

VelocityProperties.jvm_limitMaxXYReverseVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxXYVelocity_1", JR.send(this, "jm_getMaxReverseVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXYReverseVelocity_0", VelocityProperties.jvm_limitMaxXYReverseVelocity_0)

VelocityProperties.jvm_limitMaxYForwardVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxYVelocity_1", JR.send(this, "jm_getMaxForwardVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxYForwardVelocity_0", VelocityProperties.jvm_limitMaxYForwardVelocity_0)

VelocityProperties.jvm_limitMaxYReverseVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxYVelocity_1", JR.send(this, "jm_getMaxReverseVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxYReverseVelocity_0", VelocityProperties.jvm_limitMaxYReverseVelocity_0)

VelocityProperties.jvm_limitMaxXForwardVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxXVelocity_1", JR.send(this, "jm_getMaxForwardVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXForwardVelocity_0", VelocityProperties.jvm_limitMaxXForwardVelocity_0)

VelocityProperties.jvm_limitMaxXReverseVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxXVelocity_1", JR.send(this, "jm_getMaxReverseVelocity_0"))
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXReverseVelocity_0", VelocityProperties.jvm_limitMaxXReverseVelocity_0)

VelocityProperties.jvm_isOverXYMaxForwardVelocity_0 <- function(this) {
        return(JR.send(this, "jm_isOverXYMaxVelocity_1", JR.send(this, "jm_getMaxForwardVelocity_0")))
}
JR.defineMethod(VelocityProperties.jclass, "jm_isOverXYMaxForwardVelocity_0", VelocityProperties.jvm_isOverXYMaxForwardVelocity_0)

VelocityProperties.jvm_isOverXYMaxReverseVelocity_0 <- function(this) {
        return(JR.send(this, "jm_isOverXYMaxVelocity_1", JR.send(this, "jm_getMaxReverseVelocity_0")))
}
JR.defineMethod(VelocityProperties.jclass, "jm_isOverXYMaxReverseVelocity_0", VelocityProperties.jvm_isOverXYMaxReverseVelocity_0)

VelocityProperties.jvm_limitXYToForwardAndReverseMaxVelocity_0 <- function(this) {
        JR.send(this, "jm_limitMaxXYForwardVelocity_0")
        JR.send(this, "jm_limitMaxXYReverseVelocity_0")
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitXYToForwardAndReverseMaxVelocity_0", VelocityProperties.jvm_limitXYToForwardAndReverseMaxVelocity_0)

VelocityProperties.jvm_limitMaxXYVelocity_1 <- function(this, maxVelocity) {
        JR.send(this, "jm_limitMaxXVelocity_1", maxVelocity)
        JR.send(this, "jm_limitMaxYVelocity_1", maxVelocity)
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXYVelocity_1", VelocityProperties.jvm_limitMaxXYVelocity_1)

VelocityProperties.jvm_limitMaxPositiveYVelocity_1 <- function(this, maxVelocity) {
        if (JR.send(this$velocityYBasicDecimal, "jm_getUnscaled_0") > maxVelocity) {
            JR.send(this$velocityYBasicDecimal, "jm_setint_1", maxVelocity)
        }
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxPositiveYVelocity_1", VelocityProperties.jvm_limitMaxPositiveYVelocity_1)

VelocityProperties.jvm_limitMaxNegativeYVelocity_1 <- function(this, maxVelocity) {
        if (JR.send(this$velocityYBasicDecimal, "jm_getUnscaled_0") < (JR.i32(-maxVelocity))) {
            JR.send(this$velocityYBasicDecimal, "jm_setint_1", JR.i32(-maxVelocity))
        }
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxNegativeYVelocity_1", VelocityProperties.jvm_limitMaxNegativeYVelocity_1)

VelocityProperties.jvm_limitMaxYVelocity_1 <- function(this, maxVelocity) {
        JR.send(this, "jm_limitMaxPositiveYVelocity_1", maxVelocity)
        JR.send(this, "jm_limitMaxNegativeYVelocity_1", maxVelocity)
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxYVelocity_1", VelocityProperties.jvm_limitMaxYVelocity_1)

VelocityProperties.jvm_limitMaxXVelocity_1 <- function(this, maxVelocity) {
        if (JR.send(this$velocityXBasicDecimal, "jm_getUnscaled_0") > maxVelocity) {
            JR.send(this$velocityXBasicDecimal, "jm_setint_1", maxVelocity)
        }
        if (JR.send(this$velocityXBasicDecimal, "jm_getUnscaled_0") < (JR.i32(-maxVelocity))) {
            JR.send(this$velocityXBasicDecimal, "jm_setint_1", JR.i32(-maxVelocity))
        }
}
JR.defineMethod(VelocityProperties.jclass, "jm_limitMaxXVelocity_1", VelocityProperties.jvm_limitMaxXVelocity_1)

VelocityProperties.jvm_isOverXYMaxVelocity_1 <- function(this, maxVelocity) {
        if (JR.send(this$velocityXBasicDecimal, "jm_getUnscaled_0") > maxVelocity) {
            return(TRUE)
        }
        if (JR.send(this$velocityXBasicDecimal, "jm_getUnscaled_0") < (JR.i32(-maxVelocity))) {
            return(TRUE)
        }
        if (JR.send(this$velocityYBasicDecimal, "jm_getUnscaled_0") > maxVelocity) {
            return(TRUE)
        }
        if (JR.send(this$velocityYBasicDecimal, "jm_getUnscaled_0") < (JR.i32(-maxVelocity))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(VelocityProperties.jclass, "jm_isOverXYMaxVelocity_1", VelocityProperties.jvm_isOverXYMaxVelocity_1)

VelocityProperties.jvm_setVelocityi_3 <- function(this, magnitude, angle, otherAngle) {
        JR.sendSuper(VelocityProperties.jclass, this, "jm_setVelocityi_3", magnitude, angle, otherAngle)
        JR.send(this, "jm_limitXYToForwardAndReverseMaxVelocity_0")
}
JR.defineMethod(VelocityProperties.jclass, "jm_setVelocityi_3", VelocityProperties.jvm_setVelocityi_3)

VelocityProperties.jvm_addVelocityi_3 <- function(this, magnitude, angle, otherAngle) {
        JR.sendSuper(VelocityProperties.jclass, this, "jm_addVelocityi_3", magnitude, angle, otherAngle)
        JR.send(this, "jm_limitXYToForwardAndReverseMaxVelocity_0")
}
JR.defineMethod(VelocityProperties.jclass, "jm_addVelocityi_3", VelocityProperties.jvm_addVelocityi_3)



