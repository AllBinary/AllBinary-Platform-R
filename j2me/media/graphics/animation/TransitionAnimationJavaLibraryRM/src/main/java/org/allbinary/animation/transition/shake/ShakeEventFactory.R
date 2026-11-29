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
# package org.allbinary.animation.transition.shake

ShakeEventFactory.jclass <- JR.newClass("ShakeEventFactory", function() JObject.jclass, function() list(),
    list(MICRO = NULL, SMALL = NULL, MEDIUM = NULL, LARGE = NULL), FALSE)
ShakeEventFactory.jcell_instance <- NULL
ShakeEventFactory.jclinitDone <- FALSE
ShakeEventFactory.jclinit <- function() {
    if (!ShakeEventFactory.jclinitDone) {
        ShakeEventFactory.jclinitDone <<- TRUE
        ShakeEventFactory.jcell_instance <<- ShakeEventFactory.jnew_0()
    }
    invisible(NULL)
}
ShakeEventFactory.jstatic_instance <- function() { ShakeEventFactory.jclinit(); ShakeEventFactory.jcell_instance }
ShakeEventFactory.jsetstatic_instance <- function(jvalue) { ShakeEventFactory.jclinit(); ShakeEventFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ShakeEventFactory.jfields <- function(this) {
    this$MICRO <- ShakeEvent.jnew_0()
    this$SMALL <- ShakeEvent.jnew_0()
    this$MEDIUM <- ShakeEvent.jnew_0()
    this$LARGE <- ShakeEvent.jnew_0()
    invisible(NULL)
}
ShakeEventFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShakeEventFactory.jfields(this)
    invisible(this)
}
ShakeEventFactory.jnew_0 <- function() { this <- JR.newObject(ShakeEventFactory.jclass); ShakeEventFactory.jinit_0(this); this }

ShakeEventFactory.jm_getInstance_0 <- function() {
        return(ShakeEventFactory.jstatic_instance())
}

ShakeEventFactory.jvm_init_0 <- function(this) {
}
JR.defineMethod(ShakeEventFactory.jclass, "jm_init_0", ShakeEventFactory.jvm_init_0)



