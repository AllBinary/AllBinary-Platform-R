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
# package org.allbinary.input.motion.button

TouchScreenTypeFactory.jclass <- JR.newClass("TouchScreenTypeFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchScreenTypeFactory.jcell_instance <- NULL
TouchScreenTypeFactory.jclinitDone <- FALSE
TouchScreenTypeFactory.jclinit <- function() {
    if (!TouchScreenTypeFactory.jclinitDone) {
        TouchScreenTypeFactory.jclinitDone <<- TRUE
        TouchScreenTypeFactory.jcell_instance <<- TouchScreenTypeFactory.jnew_0()
    }
    invisible(NULL)
}
TouchScreenTypeFactory.jstatic_instance <- function() { TouchScreenTypeFactory.jclinit(); TouchScreenTypeFactory.jcell_instance }
TouchScreenTypeFactory.jsetstatic_instance <- function(jvalue) { TouchScreenTypeFactory.jclinit(); TouchScreenTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TouchScreenTypeFactory.jfields <- function(this) {
    invisible(NULL)
}

TouchScreenTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchScreenTypeFactory.jfields(this)
        touchScreenFactory <- TouchScreenFactory.jm_getInstance_0()
        JR.send(touchScreenFactory, "jm_setTouch_1", FALSE)
    invisible(this)
}
TouchScreenTypeFactory.jnew_0 <- function() { this <- JR.newObject(TouchScreenTypeFactory.jclass); TouchScreenTypeFactory.jinit_0(this); this }

TouchScreenTypeFactory.jm_getInstance_0 <- function() {
        return(TouchScreenTypeFactory.jstatic_instance())
}



