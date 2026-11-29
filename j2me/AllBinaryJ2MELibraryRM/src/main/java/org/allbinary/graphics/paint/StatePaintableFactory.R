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

StatePaintableFactory.jclass <- JR.newClass("StatePaintableFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
StatePaintableFactory.jcell_instance <- NULL
StatePaintableFactory.jclinitDone <- FALSE
StatePaintableFactory.jclinit <- function() {
    if (!StatePaintableFactory.jclinitDone) {
        StatePaintableFactory.jclinitDone <<- TRUE
        StatePaintableFactory.jcell_instance <<- StatePaintable.jnew_0()
    }
    invisible(NULL)
}
StatePaintableFactory.jstatic_instance <- function() { StatePaintableFactory.jclinit(); StatePaintableFactory.jcell_instance }
StatePaintableFactory.jsetstatic_instance <- function(jvalue) { StatePaintableFactory.jclinit(); StatePaintableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StatePaintableFactory.jfields <- function(this) {
    invisible(NULL)
}
StatePaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StatePaintableFactory.jfields(this)
    invisible(this)
}
StatePaintableFactory.jnew_0 <- function() { this <- JR.newObject(StatePaintableFactory.jclass); StatePaintableFactory.jinit_0(this); this }

StatePaintableFactory.jm_getInstance_0 <- function() {
        return(StatePaintableFactory.jstatic_instance())
}



