# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

AnalogLocationInput.jclass <- JR.newClass("AnalogLocationInput", function() JObject.jclass, function() list(),
    list(playerId = 0, customGPoint = NULL, rz = 0, rightTrigger = 0, leftTrigger = 0), FALSE)
AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT <- NULL
AnalogLocationInput.jclinitDone <- FALSE
AnalogLocationInput.jclinit <- function() {
    if (!AnalogLocationInput.jclinitDone) {
        AnalogLocationInput.jclinitDone <<- TRUE
        AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT <<- AnalogLocationInput.jnew_1(JR.i32(-1))
    }
    invisible(NULL)
}
AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT <- function() { AnalogLocationInput.jclinit(); AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT }
AnalogLocationInput.jsetstatic_NULL_ANALOG_LOCATION_INPUT <- function(jvalue) { AnalogLocationInput.jclinit(); AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT <<- jvalue; invisible(jvalue) }

AnalogLocationInput.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AnalogLocationInput.jinit_1 <- function(this, playerId) {
    JObject.jinit_0(this)
    AnalogLocationInput.jfields(this)
        this$playerId <- playerId
        this$customGPoint <- CustomGPoint.jnew_3(0, 0, 0)
    invisible(this)
}
AnalogLocationInput.jnew_1 <- function(jp1) { this <- JR.newObject(AnalogLocationInput.jclass); AnalogLocationInput.jinit_1(this, jp1); this }

AnalogLocationInput.jvm_getPlayerId_0 <- function(this) {
        return(this$playerId)
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_getPlayerId_0", AnalogLocationInput.jvm_getPlayerId_0)

AnalogLocationInput.jvm_getCustomGPoint_0 <- function(this) {
        return(this$customGPoint)
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_getCustomGPoint_0", AnalogLocationInput.jvm_getCustomGPoint_0)

AnalogLocationInput.jvm_getRz_0 <- function(this) {
        return(this$rz)
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_getRz_0", AnalogLocationInput.jvm_getRz_0)

AnalogLocationInput.jvm_setRz_1 <- function(this, rz) {
        this$rz <- rz
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_setRz_1", AnalogLocationInput.jvm_setRz_1)

AnalogLocationInput.jvm_getRightTrigger_0 <- function(this) {
        return(this$rightTrigger)
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_getRightTrigger_0", AnalogLocationInput.jvm_getRightTrigger_0)

AnalogLocationInput.jvm_setRightTrigger_1 <- function(this, rightTrigger) {
        this$rightTrigger <- rightTrigger
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_setRightTrigger_1", AnalogLocationInput.jvm_setRightTrigger_1)

AnalogLocationInput.jvm_getLeftTrigger_0 <- function(this) {
        return(this$leftTrigger)
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_getLeftTrigger_0", AnalogLocationInput.jvm_getLeftTrigger_0)

AnalogLocationInput.jvm_setLeftTrigger_1 <- function(this, leftTrigger) {
        this$leftTrigger <- leftTrigger
}
JR.defineMethod(AnalogLocationInput.jclass, "jm_setLeftTrigger_1", AnalogLocationInput.jvm_setLeftTrigger_1)



