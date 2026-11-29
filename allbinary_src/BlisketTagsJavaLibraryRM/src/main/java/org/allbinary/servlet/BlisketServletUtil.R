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
# package org.allbinary.servlet

BlisketServletUtil.jclass <- JR.newClass("BlisketServletUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
BlisketServletUtil.jcell_instance <- NULL
BlisketServletUtil.jclinitDone <- FALSE
BlisketServletUtil.jclinit <- function() {
    if (!BlisketServletUtil.jclinitDone) {
        BlisketServletUtil.jclinitDone <<- TRUE
        BlisketServletUtil.jcell_instance <<- BlisketServletUtil.jnew_0()
    }
    invisible(NULL)
}
BlisketServletUtil.jstatic_instance <- function() { BlisketServletUtil.jclinit(); BlisketServletUtil.jcell_instance }
BlisketServletUtil.jsetstatic_instance <- function(jvalue) { BlisketServletUtil.jclinit(); BlisketServletUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BlisketServletUtil.jfields <- function(this) {
    invisible(NULL)
}
BlisketServletUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BlisketServletUtil.jfields(this)
    invisible(this)
}
BlisketServletUtil.jnew_0 <- function() { this <- JR.newObject(BlisketServletUtil.jclass); BlisketServletUtil.jinit_0(this); this }

BlisketServletUtil.jm_getInstance_0 <- function() {
        return(BlisketServletUtil.jstatic_instance())
}

BlisketServletUtil.jvm_init_1 <- function(this, request) {
        urlGlobals <- AppUrlGlobals.jnew_0()
        JR.send(urlGlobals, "jm_setWebappPath_1", JR.send(JR.send(request, "jm_getServletContext_0"), "jm_getRealPath_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
        URLGLOBALS.jm_init_1(urlGlobals)
        WebappClassLoaderInfo.jm_setLoader_1(JR.send(JR.send(this, "jm_getClass_0"), "jm_getClassLoader_0"))
}
JR.defineMethod(BlisketServletUtil.jclass, "jm_init_1", BlisketServletUtil.jvm_init_1)



