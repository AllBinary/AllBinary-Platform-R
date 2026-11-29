# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.health

NullHealthListener.jclass <- JR.newClass("NullHealthListener", function() JObject.jclass, function() list(HealthListenerInterface.jclass),
    list(), FALSE)
NullHealthListener.jcell_NULL_HEALTH_LISTENER <- NULL
NullHealthListener.jclinitDone <- FALSE
NullHealthListener.jclinit <- function() {
    if (!NullHealthListener.jclinitDone) {
        NullHealthListener.jclinitDone <<- TRUE
        NullHealthListener.jcell_NULL_HEALTH_LISTENER <<- NullHealthListener.jnew_0()
    }
    invisible(NULL)
}
NullHealthListener.jstatic_NULL_HEALTH_LISTENER <- function() { NullHealthListener.jclinit(); NullHealthListener.jcell_NULL_HEALTH_LISTENER }
NullHealthListener.jsetstatic_NULL_HEALTH_LISTENER <- function(jvalue) { NullHealthListener.jclinit(); NullHealthListener.jcell_NULL_HEALTH_LISTENER <<- jvalue; invisible(jvalue) }

NullHealthListener.jfields <- function(this) {
    invisible(NULL)
}
NullHealthListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullHealthListener.jfields(this)
    invisible(this)
}
NullHealthListener.jnew_0 <- function() { this <- JR.newObject(NullHealthListener.jclass); NullHealthListener.jinit_0(this); this }

NullHealthListener.jvm_onHealthChange_0 <- function(this) {
}
JR.defineMethod(NullHealthListener.jclass, "jm_onHealthChange_0", NullHealthListener.jvm_onHealthChange_0)



