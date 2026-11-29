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
# package org.allbinary.graphics.paint

StatePaintable.jclass <- JR.newClass("StatePaintable", function() Paintable.jclass, function() list(StateControlledInterface.jclass),
    list(), FALSE)
StatePaintable.jclinitDone <- FALSE
StatePaintable.jclinit <- function() {
    if (!StatePaintable.jclinitDone) {
        StatePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StatePaintable.jfields <- function(this) {
    invisible(NULL)
}

StatePaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    StatePaintable.jfields(this)
    invisible(this)
}
StatePaintable.jnew_0 <- function() { this <- JR.newObject(StatePaintable.jclass); StatePaintable.jinit_0(this); this }

StatePaintable.jvm_setState_1 <- function(this, state) {
}
JR.defineMethod(StatePaintable.jclass, "jm_setState_1", StatePaintable.jvm_setState_1)



