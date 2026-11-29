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

LicensingException.jclass <- JR.newClass("LicensingException", function() Exception.jclass, function() list(),
    list(), FALSE)
LicensingException.jcell_serialVersionUID <- 0
LicensingException.jclinitDone <- FALSE
LicensingException.jclinit <- function() {
    if (!LicensingException.jclinitDone) {
        LicensingException.jclinitDone <<- TRUE
        LicensingException.jcell_serialVersionUID <<- 1
    }
    invisible(NULL)
}
LicensingException.jstatic_serialVersionUID <- function() { LicensingException.jclinit(); LicensingException.jcell_serialVersionUID }
LicensingException.jsetstatic_serialVersionUID <- function(jvalue) { LicensingException.jclinit(); LicensingException.jcell_serialVersionUID <<- jvalue; invisible(jvalue) }

LicensingException.jfields <- function(this) {
    invisible(NULL)
}

LicensingException.jinit_0 <- function(this) {
    Exception.jinit_0(this)
    LicensingException.jfields(this)
    invisible(this)
}
LicensingException.jnew_0 <- function() { this <- JR.newObject(LicensingException.jclass); LicensingException.jinit_0(this); this }

LicensingException.jinit_1 <- function(this, msg) {
        Exception.jinit_1(this, msg)
        LicensingException.jfields(this)
    invisible(this)
}
LicensingException.jnew_1 <- function(jp1) { this <- JR.newObject(LicensingException.jclass); LicensingException.jinit_1(this, jp1); this }



