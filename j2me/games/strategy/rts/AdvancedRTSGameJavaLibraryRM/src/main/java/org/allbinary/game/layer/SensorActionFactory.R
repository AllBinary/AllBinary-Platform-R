# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

SensorActionFactory.jclass <- JR.newClass("SensorActionFactory", function() JObject.jclass, function() list(),
    list(ATTACK = NULL, EVADE = NULL), FALSE)
SensorActionFactory.jcell_instance <- NULL
SensorActionFactory.jclinitDone <- FALSE
SensorActionFactory.jclinit <- function() {
    if (!SensorActionFactory.jclinitDone) {
        SensorActionFactory.jclinitDone <<- TRUE
        SensorActionFactory.jcell_instance <<- SensorActionFactory.jnew_0()
    }
    invisible(NULL)
}
SensorActionFactory.jstatic_instance <- function() { SensorActionFactory.jclinit(); SensorActionFactory.jcell_instance }
SensorActionFactory.jsetstatic_instance <- function(jvalue) { SensorActionFactory.jclinit(); SensorActionFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SensorActionFactory.jfields <- function(this) {
    this$ATTACK <- SensorAction.jnew_1("Attack")
    this$EVADE <- SensorAction.jnew_1("Evade")
    invisible(NULL)
}

SensorActionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SensorActionFactory.jfields(this)
    invisible(this)
}
SensorActionFactory.jnew_0 <- function() { this <- JR.newObject(SensorActionFactory.jclass); SensorActionFactory.jinit_0(this); this }

SensorActionFactory.jm_getInstance_0 <- function() {
        return(SensorActionFactory.jstatic_instance())
}



