# Generated Code Do Not Modify
# package org.allbinary.physics.movement

PreciseConstantVelocityMovement.jclass <- JR.newClass("PreciseConstantVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(accumulatedX = 0, accumulatedY = 0, accumulatedZ = 0, factorValue = 0), FALSE)
PreciseConstantVelocityMovement.jclinitDone <- FALSE
PreciseConstantVelocityMovement.jclinit <- function() {
    if (!PreciseConstantVelocityMovement.jclinitDone) {
        PreciseConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreciseConstantVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$factorValue <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_VALUE")
    invisible(NULL)
}

PreciseConstantVelocityMovement.jinit_2 <- function(this, basicDecimal, velocityProperties) {
        BasicConstantVelocityMovement.jinit_2(this, basicDecimal, velocityProperties)
        PreciseConstantVelocityMovement.jfields(this)
    invisible(this)
}
PreciseConstantVelocityMovement.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PreciseConstantVelocityMovement.jclass); PreciseConstantVelocityMovement.jinit_2(this, jp1, jp2); this }

PreciseConstantVelocityMovement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
}
JR.defineMethod(PreciseConstantVelocityMovement.jclass, "jm_init_3", PreciseConstantVelocityMovement.jvm_init_3)

PreciseConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
        mathUtil <- MathUtil.jm_getInstance_0()
        velocityProperties <- JR.send(this, "jm_getVelocityProperties_0")
        this$accumulatedX <- JR.i32((JR.i64(this$accumulatedX + JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0"))))
        this$accumulatedY <- JR.i32((JR.i64(this$accumulatedY + JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0"))))
        this$accumulatedZ <- JR.i32((JR.i64(this$accumulatedZ + JR.send(JR.send(velocityProperties, "jm_getVelocityZBasicDecimalP_0"), "jm_getUnscaled_0"))))
        JR.send(layer, "jm_moveDXYZ_3", JR.idiv(this$accumulatedX, this$factorValue), JR.idiv(this$accumulatedY, this$factorValue), JR.idiv(this$accumulatedZ, this$factorValue))
        if (JR.send(mathUtil, "jm_abs_1", this$accumulatedX) > this$factorValue) {
            this$accumulatedX <- 0
        }
        if (JR.send(mathUtil, "jm_abs_1", this$accumulatedY) > this$factorValue) {
            this$accumulatedY <- 0
        }
        if (JR.send(mathUtil, "jm_abs_1", this$accumulatedZ) > this$factorValue) {
            this$accumulatedZ <- 0
        }
}
JR.defineMethod(PreciseConstantVelocityMovement.jclass, "jm_process_1", PreciseConstantVelocityMovement.jvm_process_1)



