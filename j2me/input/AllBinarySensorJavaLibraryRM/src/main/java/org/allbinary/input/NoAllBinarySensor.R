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
# package org.allbinary.input

NoAllBinarySensor.jclass <- JR.newClass("NoAllBinarySensor", function() AllBinarySensor.jclass, function() list(),
    list(), FALSE)
NoAllBinarySensor.jcell_instance <- NULL
NoAllBinarySensor.jclinitDone <- FALSE
NoAllBinarySensor.jclinit <- function() {
    if (!NoAllBinarySensor.jclinitDone) {
        NoAllBinarySensor.jclinitDone <<- TRUE
        NoAllBinarySensor.jcell_instance <<- NoAllBinarySensor.jnew_0()
    }
    invisible(NULL)
}
NoAllBinarySensor.jstatic_instance <- function() { NoAllBinarySensor.jclinit(); NoAllBinarySensor.jcell_instance }
NoAllBinarySensor.jsetstatic_instance <- function(jvalue) { NoAllBinarySensor.jclinit(); NoAllBinarySensor.jcell_instance <<- jvalue; invisible(jvalue) }

NoAllBinarySensor.jfields <- function(this) {
    invisible(NULL)
}

NoAllBinarySensor.jinit_0 <- function(this) {
    AllBinarySensor.jinit_0(this)
    NoAllBinarySensor.jfields(this)
    invisible(this)
}
NoAllBinarySensor.jnew_0 <- function() { this <- JR.newObject(NoAllBinarySensor.jclass); NoAllBinarySensor.jinit_0(this); this }

NoAllBinarySensor.jm_getInstance_0 <- function() {
        return(NoAllBinarySensor.jstatic_instance())
}



