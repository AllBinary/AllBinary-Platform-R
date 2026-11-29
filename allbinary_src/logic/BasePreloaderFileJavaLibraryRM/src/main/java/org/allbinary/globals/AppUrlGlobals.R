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

#implements
AppUrlGlobals.jclass <- JR.newClass("AppUrlGlobals", function() UrlGlobalsInterface.jclass, function() list(),
    list(path = NULL), FALSE)
AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS <- NULL
AppUrlGlobals.jclinitDone <- FALSE
AppUrlGlobals.jclinit <- function() {
    if (!AppUrlGlobals.jclinitDone) {
        AppUrlGlobals.jclinitDone <<- TRUE
        AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS <<- AppUrlGlobals.jnew_0()
    }
    invisible(NULL)
}
AppUrlGlobals.jstatic_NULL_APP_URL_GLOBALS <- function() { AppUrlGlobals.jclinit(); AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS }
AppUrlGlobals.jsetstatic_NULL_APP_URL_GLOBALS <- function(jvalue) { AppUrlGlobals.jclinit(); AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS <<- jvalue; invisible(jvalue) }

AppUrlGlobals.jfields <- function(this) {
    this$path <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}
AppUrlGlobals.jinit_0 <- function(this) {
    UrlGlobalsInterface.jinit_0(this)
    AppUrlGlobals.jfields(this)
    invisible(this)
}
AppUrlGlobals.jnew_0 <- function() { this <- JR.newObject(AppUrlGlobals.jclass); AppUrlGlobals.jinit_0(this); this }

AppUrlGlobals.jvm_isTestingMode_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AppUrlGlobals.jclass, "jm_isTestingMode_0", AppUrlGlobals.jvm_isTestingMode_0)

AppUrlGlobals.jvm_getWebappPath_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(AppUrlGlobals.jclass, "jm_getWebappPath_0", AppUrlGlobals.jvm_getWebappPath_0)

AppUrlGlobals.jvm_setWebappPath_1 <- function(this, path) {
        this$path <- path
        if (!(JR.endsWith(this$path, "\\") || JR.endsWith(this$path, "/"))) {
            this$path <- JR.concat(JR.str(this$path), "\\")
        }
}
JR.defineMethod(AppUrlGlobals.jclass, "jm_setWebappPath_1", AppUrlGlobals.jvm_setWebappPath_1)

AppUrlGlobals.jvm_getTestHtmlPath_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AppUrlGlobals.jclass, "jm_getTestHtmlPath_0", AppUrlGlobals.jvm_getTestHtmlPath_0)

AppUrlGlobals.jvm_getMainPath_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(AppUrlGlobals.jclass, "jm_getMainPath_0", AppUrlGlobals.jvm_getMainPath_0)



