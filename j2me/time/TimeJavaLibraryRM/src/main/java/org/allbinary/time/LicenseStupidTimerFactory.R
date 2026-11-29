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
# package org.allbinary.time

LicenseStupidTimerFactory.jclass <- JR.newClass("LicenseStupidTimerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseStupidTimerFactory.jcell_instance <- NULL
LicenseStupidTimerFactory.jclinitDone <- FALSE
LicenseStupidTimerFactory.jclinit <- function() {
    if (!LicenseStupidTimerFactory.jclinitDone) {
        LicenseStupidTimerFactory.jclinitDone <<- TRUE
        LicenseStupidTimerFactory.jcell_instance <<- StupidTimer.jnew_0()
    }
    invisible(NULL)
}
LicenseStupidTimerFactory.jstatic_instance <- function() { LicenseStupidTimerFactory.jclinit(); LicenseStupidTimerFactory.jcell_instance }
LicenseStupidTimerFactory.jsetstatic_instance <- function(jvalue) { LicenseStupidTimerFactory.jclinit(); LicenseStupidTimerFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseStupidTimerFactory.jfields <- function(this) {
    invisible(NULL)
}
LicenseStupidTimerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseStupidTimerFactory.jfields(this)
    invisible(this)
}
LicenseStupidTimerFactory.jnew_0 <- function() { this <- JR.newObject(LicenseStupidTimerFactory.jclass); LicenseStupidTimerFactory.jinit_0(this); this }

LicenseStupidTimerFactory.jm_getInstance_0 <- function() {
        return(LicenseStupidTimerFactory.jstatic_instance())
}



