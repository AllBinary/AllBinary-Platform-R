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

UrlGlobalsData.jclass <- JR.newClass("UrlGlobalsData", function() JObject.jclass, function() list(),
    list(), FALSE)
UrlGlobalsData.jcell_NAME <- NULL
UrlGlobalsData.jcell_WEBAPPPATH <- NULL
UrlGlobalsData.jcell_TESTINGMODE <- NULL
UrlGlobalsData.jcell_TESTINGHTMLPATH <- NULL
UrlGlobalsData.jcell_MAINPATH <- NULL
UrlGlobalsData.jclinitDone <- FALSE
UrlGlobalsData.jclinit <- function() {
    if (!UrlGlobalsData.jclinitDone) {
        UrlGlobalsData.jclinitDone <<- TRUE
        UrlGlobalsData.jcell_NAME <<- "URLGLOBALS_NAME"
        UrlGlobalsData.jcell_WEBAPPPATH <<- "URLGLOBALS_WEBAPPPATH"
        UrlGlobalsData.jcell_TESTINGMODE <<- "URLGLOBALS_TESTINGMODE"
        UrlGlobalsData.jcell_TESTINGHTMLPATH <<- "URLGLOBALS_TESTINGHTMLPATH"
        UrlGlobalsData.jcell_MAINPATH <<- "URLGLOBALS_MAINPATH"
    }
    invisible(NULL)
}
UrlGlobalsData.jstatic_NAME <- function() { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_NAME }
UrlGlobalsData.jsetstatic_NAME <- function(jvalue) { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_NAME <<- jvalue; invisible(jvalue) }
UrlGlobalsData.jstatic_WEBAPPPATH <- function() { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_WEBAPPPATH }
UrlGlobalsData.jsetstatic_WEBAPPPATH <- function(jvalue) { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_WEBAPPPATH <<- jvalue; invisible(jvalue) }
UrlGlobalsData.jstatic_TESTINGMODE <- function() { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_TESTINGMODE }
UrlGlobalsData.jsetstatic_TESTINGMODE <- function(jvalue) { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_TESTINGMODE <<- jvalue; invisible(jvalue) }
UrlGlobalsData.jstatic_TESTINGHTMLPATH <- function() { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_TESTINGHTMLPATH }
UrlGlobalsData.jsetstatic_TESTINGHTMLPATH <- function(jvalue) { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_TESTINGHTMLPATH <<- jvalue; invisible(jvalue) }
UrlGlobalsData.jstatic_MAINPATH <- function() { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_MAINPATH }
UrlGlobalsData.jsetstatic_MAINPATH <- function(jvalue) { UrlGlobalsData.jclinit(); UrlGlobalsData.jcell_MAINPATH <<- jvalue; invisible(jvalue) }

UrlGlobalsData.jfields <- function(this) {
    invisible(NULL)
}

UrlGlobalsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UrlGlobalsData.jfields(this)
    invisible(this)
}
UrlGlobalsData.jnew_0 <- function() { this <- JR.newObject(UrlGlobalsData.jclass); UrlGlobalsData.jinit_0(this); this }



