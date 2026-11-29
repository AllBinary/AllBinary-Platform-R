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
# package org.allbinary.game.layer

Driver.jclass <- JR.newClass("Driver", function() JObject.jclass, function() list(),
    list(turnSpeed = NULL, trackPathSelectionSkill = NULL, aggression = NULL), FALSE)
Driver.jcell_NULL_DRIVER <- NULL
Driver.jclinitDone <- FALSE
Driver.jclinit <- function() {
    if (!Driver.jclinitDone) {
        Driver.jclinitDone <<- TRUE
        Driver.jcell_NULL_DRIVER <<- Driver.jnew_3(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0), Aggression.jnew_3(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)))
    }
    invisible(NULL)
}
Driver.jstatic_NULL_DRIVER <- function() { Driver.jclinit(); Driver.jcell_NULL_DRIVER }
Driver.jsetstatic_NULL_DRIVER <- function(jvalue) { Driver.jclinit(); Driver.jcell_NULL_DRIVER <<- jvalue; invisible(jvalue) }

Driver.jfields <- function(this) {
    this$turnSpeed <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    this$trackPathSelectionSkill <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    invisible(NULL)
    invisible(NULL)
}

Driver.jinit_3 <- function(this, turnSpeed, trackPathSelectionSkill, aggression) {
    JObject.jinit_0(this)
    Driver.jfields(this)
        JR.send(this, "jm_setTurnSpeed_1", turnSpeed)
        JR.send(this, "jm_setTrackPathSelectionSkill_1", trackPathSelectionSkill)
        this$aggression <- aggression
    invisible(this)
}
Driver.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(Driver.jclass); Driver.jinit_3(this, jp1, jp2, jp3); this }

Driver.jvm_getTurnSpeed_0 <- function(this) {
        return(this$turnSpeed)
}
JR.defineMethod(Driver.jclass, "jm_getTurnSpeed_0", Driver.jvm_getTurnSpeed_0)

Driver.jvm_setTurnSpeed_1 <- function(this, turnSpeed) {
        this$turnSpeed <- turnSpeed
}
JR.defineMethod(Driver.jclass, "jm_setTurnSpeed_1", Driver.jvm_setTurnSpeed_1)

Driver.jvm_getTrackPathSelectionSkill_0 <- function(this) {
        return(this$trackPathSelectionSkill)
}
JR.defineMethod(Driver.jclass, "jm_getTrackPathSelectionSkill_0", Driver.jvm_getTrackPathSelectionSkill_0)

Driver.jvm_setTrackPathSelectionSkill_1 <- function(this, trackPathSelectionSkill) {
        this$trackPathSelectionSkill <- trackPathSelectionSkill
}
JR.defineMethod(Driver.jclass, "jm_setTrackPathSelectionSkill_1", Driver.jvm_setTrackPathSelectionSkill_1)

Driver.jvm_getAggression_0 <- function(this) {
        return(this$aggression)
}
JR.defineMethod(Driver.jclass, "jm_getAggression_0", Driver.jvm_getAggression_0)

Driver.jvm_setAggression_1 <- function(this, aggression) {
        this$aggression <- aggression
}
JR.defineMethod(Driver.jclass, "jm_setAggression_1", Driver.jvm_setAggression_1)



