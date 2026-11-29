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
# package org.allbinary.logic.system.loader

WebappClassLoaderInfo.jclass <- JR.newClass("WebappClassLoaderInfo", function() JObject.jclass, function() list(),
    list(), FALSE)
WebappClassLoaderInfo.jcell_classLoader <- NULL
WebappClassLoaderInfo.jclinitDone <- FALSE
WebappClassLoaderInfo.jclinit <- function() {
    if (!WebappClassLoaderInfo.jclinitDone) {
        WebappClassLoaderInfo.jclinitDone <<- TRUE
        WebappClassLoaderInfo.jcell_classLoader <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
WebappClassLoaderInfo.jstatic_classLoader <- function() { WebappClassLoaderInfo.jclinit(); WebappClassLoaderInfo.jcell_classLoader }
WebappClassLoaderInfo.jsetstatic_classLoader <- function(jvalue) { WebappClassLoaderInfo.jclinit(); WebappClassLoaderInfo.jcell_classLoader <<- jvalue; invisible(jvalue) }

WebappClassLoaderInfo.jfields <- function(this) {
    invisible(NULL)
}

WebappClassLoaderInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WebappClassLoaderInfo.jfields(this)
    invisible(this)
}
WebappClassLoaderInfo.jnew_0 <- function() { this <- JR.newObject(WebappClassLoaderInfo.jclass); WebappClassLoaderInfo.jinit_0(this); this }

WebappClassLoaderInfo.jm_setLoader_1 <- function(classLoader) {
        WebappClassLoaderInfo.jsetstatic_classLoader(classLoader)
}

WebappClassLoaderInfo.jm_getLoader_0 <- function() {
        return(WebappClassLoaderInfo.jstatic_classLoader())
}



