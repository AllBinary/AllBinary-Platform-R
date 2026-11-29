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
# package org.allbinary.globals

URLGLOBALS.jclass <- JR.newClass("URLGLOBALS", function() JObject.jclass, function() list(),
    list(), FALSE)
URLGLOBALS.jcell_urlGlobalsInterface <- NULL
URLGLOBALS.jclinitDone <- FALSE
URLGLOBALS.jclinit <- function() {
    if (!URLGLOBALS.jclinitDone) {
        URLGLOBALS.jclinitDone <<- TRUE
        URLGLOBALS.jcell_urlGlobalsInterface <<- AppUrlGlobals.jstatic_NULL_APP_URL_GLOBALS()
    }
    invisible(NULL)
}
URLGLOBALS.jstatic_urlGlobalsInterface <- function() { URLGLOBALS.jclinit(); URLGLOBALS.jcell_urlGlobalsInterface }
URLGLOBALS.jsetstatic_urlGlobalsInterface <- function(jvalue) { URLGLOBALS.jclinit(); URLGLOBALS.jcell_urlGlobalsInterface <<- jvalue; invisible(jvalue) }

URLGLOBALS.jfields <- function(this) {
    invisible(NULL)
}
URLGLOBALS.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    URLGLOBALS.jfields(this)
    invisible(this)
}
URLGLOBALS.jnew_0 <- function() { this <- JR.newObject(URLGLOBALS.jclass); URLGLOBALS.jinit_0(this); this }

URLGLOBALS.jm_init_1 <- function(urlGlobalsInterface) {
        URLGLOBALS.jsetstatic_urlGlobalsInterface(urlGlobalsInterface)
}

URLGLOBALS.jm_isTestingMode_0 <- function() {
        return(JR.send(URLGLOBALS.jstatic_urlGlobalsInterface(), "jm_isTestingMode_0"))
}

URLGLOBALS.jm_getWebappPath_0 <- function() {
        return(JR.send(URLGLOBALS.jstatic_urlGlobalsInterface(), "jm_getWebappPath_0"))
}

URLGLOBALS.jm_getTestHtmlPath_0 <- function() {
        return(JR.send(URLGLOBALS.jstatic_urlGlobalsInterface(), "jm_getTestHtmlPath_0"))
}

URLGLOBALS.jm_getMainPath_0 <- function() {
        return(JR.send(URLGLOBALS.jstatic_urlGlobalsInterface(), "jm_getMainPath_0"))
}



