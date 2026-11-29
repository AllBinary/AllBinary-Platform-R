# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

AnalogLocationInputFactory.jclass <- JR.newClass("AnalogLocationInputFactory", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
AnalogLocationInputFactory.jcell_instance <- NULL
AnalogLocationInputFactory.jclinitDone <- FALSE
AnalogLocationInputFactory.jclinit <- function() {
    if (!AnalogLocationInputFactory.jclinitDone) {
        AnalogLocationInputFactory.jclinitDone <<- TRUE
        AnalogLocationInputFactory.jcell_instance <<- AnalogLocationInputFactory.jnew_0()
    }
    invisible(NULL)
}
AnalogLocationInputFactory.jstatic_instance <- function() { AnalogLocationInputFactory.jclinit(); AnalogLocationInputFactory.jcell_instance }
AnalogLocationInputFactory.jsetstatic_instance <- function(jvalue) { AnalogLocationInputFactory.jclinit(); AnalogLocationInputFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AnalogLocationInputFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AnalogLocationInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnalogLocationInputFactory.jfields(this)
    invisible(this)
}
AnalogLocationInputFactory.jnew_0 <- function() { this <- JR.newObject(AnalogLocationInputFactory.jclass); AnalogLocationInputFactory.jinit_0(this); this }

AnalogLocationInputFactory.jm_getInstance_0 <- function() {
        return(AnalogLocationInputFactory.jstatic_instance())
}

AnalogLocationInputFactory.jvm_addPlayer_1 <- function(this, playerInputId) {
        analogLocationInput <- AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT()
        if (playerInputId < JR.send(this$list, "jm_size_0")) {
            analogLocationInput <- JR.send(this$list, "jm_get_1", playerInputId)
        }
        if (JR.same(analogLocationInput, AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT())) {
            analogLocationInput <- AnalogLocationInput.jnew_1(playerInputId)
            JR.send(this$list, "jm_add_1", analogLocationInput)
        }
}
JR.defineMethod(AnalogLocationInputFactory.jclass, "jm_addPlayer_1", AnalogLocationInputFactory.jvm_addPlayer_1)

AnalogLocationInputFactory.jvm_getInstanceForPlayer_1 <- function(this, playerInputId) {
        return(JR.send(this$list, "jm_get_1", playerInputId))
}
JR.defineMethod(AnalogLocationInputFactory.jclass, "jm_getInstanceForPlayer_1", AnalogLocationInputFactory.jvm_getInstanceForPlayer_1)

AnalogLocationInputFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(AnalogLocationInputFactory.jclass, "jm_getList_0", AnalogLocationInputFactory.jvm_getList_0)



