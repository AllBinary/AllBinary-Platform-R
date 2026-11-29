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
# package org.allbinary.input.motion.button

TouchScreenTypesFactory.jclass <- JR.newClass("TouchScreenTypesFactory", function() JObject.jclass, function() list(),
    list(FINGER = NULL, NOTOUCH = NULL, STYLUS = NULL, UNDEFINED = NULL), FALSE)
TouchScreenTypesFactory.jcell_instance <- NULL
TouchScreenTypesFactory.jclinitDone <- FALSE
TouchScreenTypesFactory.jclinit <- function() {
    if (!TouchScreenTypesFactory.jclinitDone) {
        TouchScreenTypesFactory.jclinitDone <<- TRUE
        TouchScreenTypesFactory.jcell_instance <<- TouchScreenTypesFactory.jnew_0()
    }
    invisible(NULL)
}
TouchScreenTypesFactory.jstatic_instance <- function() { TouchScreenTypesFactory.jclinit(); TouchScreenTypesFactory.jcell_instance }
TouchScreenTypesFactory.jsetstatic_instance <- function(jvalue) { TouchScreenTypesFactory.jclinit(); TouchScreenTypesFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TouchScreenTypesFactory.jfields <- function(this) {
    this$FINGER <- TouchScreenType.jnew_1("Finger")
    this$NOTOUCH <- TouchScreenType.jnew_1("No Touch")
    this$STYLUS <- TouchScreenType.jnew_1("Stylus")
    this$UNDEFINED <- TouchScreenType.jnew_1("Undefined")
    invisible(NULL)
}
TouchScreenTypesFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchScreenTypesFactory.jfields(this)
    invisible(this)
}
TouchScreenTypesFactory.jnew_0 <- function() { this <- JR.newObject(TouchScreenTypesFactory.jclass); TouchScreenTypesFactory.jinit_0(this); this }

TouchScreenTypesFactory.jm_getInstance_0 <- function() {
        return(TouchScreenTypesFactory.jstatic_instance())
}



