# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

AppNameLicensingAdConfiguration.jclass <- JR.newClass("AppNameLicensingAdConfiguration", function() AdConfiguration.jclass, function() list(),
    list(), FALSE)
AppNameLicensingAdConfiguration.jclinitDone <- FALSE
AppNameLicensingAdConfiguration.jclinit <- function() {
    if (!AppNameLicensingAdConfiguration.jclinitDone) {
        AppNameLicensingAdConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AppNameLicensingAdConfiguration.jfields <- function(this) {
    invisible(NULL)
}

AppNameLicensingAdConfiguration.jinit_0 <- function(this) {
        AdConfiguration.jinit_1(this, JR.arrayOf(list(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
        AppNameLicensingAdConfiguration.jfields(this)
    invisible(this)
}
AppNameLicensingAdConfiguration.jnew_0 <- function() { this <- JR.newObject(AppNameLicensingAdConfiguration.jclass); AppNameLicensingAdConfiguration.jinit_0(this); this }



