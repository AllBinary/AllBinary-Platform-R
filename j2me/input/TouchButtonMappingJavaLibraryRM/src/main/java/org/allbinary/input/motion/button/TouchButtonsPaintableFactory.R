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

TouchButtonsPaintableFactory.jclass <- JR.newClass("TouchButtonsPaintableFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchButtonsPaintableFactory.jclinitDone <- FALSE
TouchButtonsPaintableFactory.jclinit <- function() {
    if (!TouchButtonsPaintableFactory.jclinitDone) {
        TouchButtonsPaintableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsPaintableFactory.jfields <- function(this) {
    invisible(NULL)
}
TouchButtonsPaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonsPaintableFactory.jfields(this)
    invisible(this)
}
TouchButtonsPaintableFactory.jnew_0 <- function() { this <- JR.newObject(TouchButtonsPaintableFactory.jclass); TouchButtonsPaintableFactory.jinit_0(this); this }

TouchButtonsPaintableFactory.jm_getInstance_1 <- function(basicColor) {
        return(TouchButtonsPaintable.jnew_1(basicColor))
}



