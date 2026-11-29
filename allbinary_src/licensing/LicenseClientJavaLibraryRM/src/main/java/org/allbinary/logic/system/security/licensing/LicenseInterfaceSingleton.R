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

LicenseInterfaceSingleton.jclass <- JR.newClass("LicenseInterfaceSingleton", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseInterfaceSingleton.jcell_licenseInterface <- NULL
LicenseInterfaceSingleton.jclinitDone <- FALSE
LicenseInterfaceSingleton.jclinit <- function() {
    if (!LicenseInterfaceSingleton.jclinitDone) {
        LicenseInterfaceSingleton.jclinitDone <<- TRUE
        LicenseInterfaceSingleton.jcell_licenseInterface <<- AbeNoLicense.jm_getInstance_0()
    }
    invisible(NULL)
}
LicenseInterfaceSingleton.jstatic_licenseInterface <- function() { LicenseInterfaceSingleton.jclinit(); LicenseInterfaceSingleton.jcell_licenseInterface }
LicenseInterfaceSingleton.jsetstatic_licenseInterface <- function(jvalue) { LicenseInterfaceSingleton.jclinit(); LicenseInterfaceSingleton.jcell_licenseInterface <<- jvalue; invisible(jvalue) }

LicenseInterfaceSingleton.jfields <- function(this) {
    invisible(NULL)
}
LicenseInterfaceSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseInterfaceSingleton.jfields(this)
    invisible(this)
}
LicenseInterfaceSingleton.jnew_0 <- function() { this <- JR.newObject(LicenseInterfaceSingleton.jclass); LicenseInterfaceSingleton.jinit_0(this); this }

LicenseInterfaceSingleton.jm_getInstance_0 <- function() {
        return(LicenseInterfaceSingleton.jstatic_licenseInterface())
}

LicenseInterfaceSingleton.jm_init_1 <- function(licenseInterface) {
        if (!is.null(licenseInterface)) {
            LicenseInterfaceSingleton.jsetstatic_licenseInterface(licenseInterface)
        }
}



