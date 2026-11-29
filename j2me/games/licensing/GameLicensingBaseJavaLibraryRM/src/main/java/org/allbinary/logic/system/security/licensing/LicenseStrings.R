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
# package org.allbinary.logic.system.security.licensing

LicenseStrings.jclass <- JR.newClass("LicenseStrings", function() JObject.jclass, function() list(),
    list(LOCKED = NULL), FALSE)
LicenseStrings.jcell_instance <- NULL
LicenseStrings.jclinitDone <- FALSE
LicenseStrings.jclinit <- function() {
    if (!LicenseStrings.jclinitDone) {
        LicenseStrings.jclinitDone <<- TRUE
        LicenseStrings.jcell_instance <<- LicenseStrings.jnew_0()
    }
    invisible(NULL)
}
LicenseStrings.jstatic_instance <- function() { LicenseStrings.jclinit(); LicenseStrings.jcell_instance }
LicenseStrings.jsetstatic_instance <- function(jvalue) { LicenseStrings.jclinit(); LicenseStrings.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseStrings.jfields <- function(this) {
    this$LOCKED <- "Demo Locked Feature"
    invisible(NULL)
}
LicenseStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseStrings.jfields(this)
    invisible(this)
}
LicenseStrings.jnew_0 <- function() { this <- JR.newObject(LicenseStrings.jclass); LicenseStrings.jinit_0(this); this }

LicenseStrings.jm_getInstance_0 <- function() {
        return(LicenseStrings.jstatic_instance())
}



