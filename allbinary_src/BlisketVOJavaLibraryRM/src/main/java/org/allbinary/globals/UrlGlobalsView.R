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

UrlGlobalsView.jclass <- JR.newClass("UrlGlobalsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(), FALSE)
UrlGlobalsView.jclinitDone <- FALSE
UrlGlobalsView.jclinit <- function() {
    if (!UrlGlobalsView.jclinitDone) {
        UrlGlobalsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UrlGlobalsView.jfields <- function(this) {
    invisible(NULL)
}

UrlGlobalsView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UrlGlobalsView.jfields(this)
    invisible(this)
}
UrlGlobalsView.jnew_0 <- function() { this <- JR.newObject(UrlGlobalsView.jclass); UrlGlobalsView.jinit_0(this); this }

UrlGlobalsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", UrlGlobalsData.jstatic_WEBAPPPATH(), URLGLOBALS.jm_getWebappPath_0())
        node <- ModDomHelper.jm_createNameValueNodes_3(document, UrlGlobalsData.jstatic_NAME(), hashMap)
        return(node)
}
JR.defineMethod(UrlGlobalsView.jclass, "jm_toXmlNode_1", UrlGlobalsView.jvm_toXmlNode_1)



