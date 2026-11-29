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

Globals.jclass <- JR.newClass("Globals", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
Globals.jcell_instance <- NULL
Globals.jclinitDone <- FALSE
Globals.jclinit <- function() {
    if (!Globals.jclinitDone) {
        Globals.jclinitDone <<- TRUE
        Globals.jcell_instance <<- Globals.jnew_0()
    }
    invisible(NULL)
}
Globals.jstatic_instance <- function() { Globals.jclinit(); Globals.jcell_instance }
Globals.jsetstatic_instance <- function(jvalue) { Globals.jclinit(); Globals.jcell_instance <<- jvalue; invisible(jvalue) }

Globals.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

Globals.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Globals.jfields(this)
    invisible(this)
}
Globals.jnew_0 <- function() { this <- JR.newObject(Globals.jclass); Globals.jinit_0(this); this }

Globals.jm_getInstance_0 <- function() {
        return(Globals.jstatic_instance())
}

Globals.jvm_init_2 <- function(this, classLoader, pathString) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        appUrlGlobals <- AppUrlGlobals.jnew_0()
        JR.send(appUrlGlobals, "jm_setWebappPath_1", pathString)
        URLGLOBALS.jm_init_1(appUrlGlobals)
        WebappClassLoaderInfo.jm_setLoader_1(classLoader)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Setting Up AllBinary System Configuration Args: ")
        JR.send(stringBuffer, "jm_append_1", pathString)
        JR.send(stringBuffer, "jm_append_1", " ClassLoader: ")
        JR.send(stringBuffer, "jm_append_1", JR.className(classLoader))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "INIT"))
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", pathString)) {
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "No Path Provided. Using Process Path: ")
            JR.send(stringBuffer, "jm_append_1", pathString)
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "EQUALS"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "INIT"))
        }
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", "Webapp Path Set To: ")
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "INIT"))
}
JR.defineMethod(Globals.jclass, "jm_init_2", Globals.jvm_init_2)



