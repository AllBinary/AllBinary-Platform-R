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

WebAppUrlGlobals.jclass <- JR.newClass("WebAppUrlGlobals", function() UrlGlobalsInterface.jclass, function() list(),
    list(path = NULL, isWebappPathSet = FALSE), FALSE)
WebAppUrlGlobals.jclinitDone <- FALSE
WebAppUrlGlobals.jclinit <- function() {
    if (!WebAppUrlGlobals.jclinitDone) {
        WebAppUrlGlobals.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WebAppUrlGlobals.jfields <- function(this) {
    invisible(NULL)
    this$isWebappPathSet <- FALSE
    invisible(NULL)
}
WebAppUrlGlobals.jinit_0 <- function(this) {
    UrlGlobalsInterface.jinit_0(this)
    WebAppUrlGlobals.jfields(this)
    invisible(this)
}
WebAppUrlGlobals.jnew_0 <- function() { this <- JR.newObject(WebAppUrlGlobals.jclass); WebAppUrlGlobals.jinit_0(this); this }

WebAppUrlGlobals.jvm_isTestingMode_0 <- function(this) {
        return(JR.send(InitInfo.jm_getInstance_0(), "jm_isTesting_0"))
}
JR.defineMethod(WebAppUrlGlobals.jclass, "jm_isTestingMode_0", WebAppUrlGlobals.jvm_isTestingMode_0)

WebAppUrlGlobals.jvm_getWebappPath_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(WebAppUrlGlobals.jclass, "jm_getWebappPath_0", WebAppUrlGlobals.jvm_getWebappPath_0)

WebAppUrlGlobals.jvm_setWebappPath_1 <- function(this, path) {
        path <- path
        this$isWebappPathSet <- TRUE
}
JR.defineMethod(WebAppUrlGlobals.jclass, "jm_setWebappPath_1", WebAppUrlGlobals.jvm_setWebappPath_1)

WebAppUrlGlobals.jvm_getTestHtmlPath_0 <- function(this) {
        return(JR.send(InitInfo.jm_getInstance_0(), "jm_getTestHtmlPath_0"))
}
JR.defineMethod(WebAppUrlGlobals.jclass, "jm_getTestHtmlPath_0", WebAppUrlGlobals.jvm_getTestHtmlPath_0)

WebAppUrlGlobals.jvm_getMainPath_0 <- function(this) {
        mainPath <- JR.send(InitInfo.jm_getInstance_0(), "jm_getMainPath_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", mainPath)) {
            return(mainPath)
        } else if (this$isWebappPathSet) {
            return(JR.send(this, "jm_getWebappPath_0"))
        } else {
            JR.throw(Exception.jnew_1("Webapp Path is not set"))
        }
}
JR.defineMethod(WebAppUrlGlobals.jclass, "jm_getMainPath_0", WebAppUrlGlobals.jvm_getMainPath_0)



