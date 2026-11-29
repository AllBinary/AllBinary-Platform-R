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

UrlGlobalsInterface.jclass <- JR.newClass("UrlGlobalsInterface", function() JObject.jclass, function() list(),
    list(), FALSE)
UrlGlobalsInterface.jclinitDone <- FALSE
UrlGlobalsInterface.jclinit <- function() {
    if (!UrlGlobalsInterface.jclinitDone) {
        UrlGlobalsInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UrlGlobalsInterface.jfields <- function(this) {
    invisible(NULL)
}
UrlGlobalsInterface.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UrlGlobalsInterface.jfields(this)
    invisible(this)
}
UrlGlobalsInterface.jnew_0 <- function() { this <- JR.newObject(UrlGlobalsInterface.jclass); UrlGlobalsInterface.jinit_0(this); this }

UrlGlobalsInterface.jvm_getMainPath_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(UrlGlobalsInterface.jclass, "jm_getMainPath_0", UrlGlobalsInterface.jvm_getMainPath_0)

UrlGlobalsInterface.jvm_getTestHtmlPath_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(UrlGlobalsInterface.jclass, "jm_getTestHtmlPath_0", UrlGlobalsInterface.jvm_getTestHtmlPath_0)

UrlGlobalsInterface.jvm_getWebappPath_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(UrlGlobalsInterface.jclass, "jm_getWebappPath_0", UrlGlobalsInterface.jvm_getWebappPath_0)

UrlGlobalsInterface.jvm_isTestingMode_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(UrlGlobalsInterface.jclass, "jm_isTestingMode_0", UrlGlobalsInterface.jvm_isTestingMode_0)



