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

NoButtonsTouchInputFactory.jclass <- JR.newClass("NoButtonsTouchInputFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NoButtonsTouchInputFactory.jcell_instance <- NULL
NoButtonsTouchInputFactory.jclinitDone <- FALSE
NoButtonsTouchInputFactory.jclinit <- function() {
    if (!NoButtonsTouchInputFactory.jclinitDone) {
        NoButtonsTouchInputFactory.jclinitDone <<- TRUE
        NoButtonsTouchInputFactory.jcell_instance <<- BaseTouchInput.jnew_0()
    }
    invisible(NULL)
}
NoButtonsTouchInputFactory.jstatic_instance <- function() { NoButtonsTouchInputFactory.jclinit(); NoButtonsTouchInputFactory.jcell_instance }
NoButtonsTouchInputFactory.jsetstatic_instance <- function(jvalue) { NoButtonsTouchInputFactory.jclinit(); NoButtonsTouchInputFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NoButtonsTouchInputFactory.jfields <- function(this) {
    invisible(NULL)
}
NoButtonsTouchInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoButtonsTouchInputFactory.jfields(this)
    invisible(this)
}
NoButtonsTouchInputFactory.jnew_0 <- function() { this <- JR.newObject(NoButtonsTouchInputFactory.jclass); NoButtonsTouchInputFactory.jinit_0(this); this }

NoButtonsTouchInputFactory.jm_getInstance_0 <- function() {
        return(NoButtonsTouchInputFactory.jstatic_instance())
}



