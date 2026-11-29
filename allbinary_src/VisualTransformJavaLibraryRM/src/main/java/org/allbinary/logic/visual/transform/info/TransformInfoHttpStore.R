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
# package org.allbinary.logic.visual.transform.info

TransformInfoHttpStore.jclass <- JR.newClass("TransformInfoHttpStore", function() TransformInfoHttp.jclass, function() list(TransformInfoHttpStoreInterface.jclass),
    list(logUtil = NULL), FALSE)
TransformInfoHttpStore.jclinitDone <- FALSE
TransformInfoHttpStore.jclinit <- function() {
    if (!TransformInfoHttpStore.jclinitDone) {
        TransformInfoHttpStore.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpStore.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoHttpStore.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        TransformInfoHttp.jinit_3(this, propertiesHashMap, pageContext, TRUE)
        TransformInfoHttpStore.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
TransformInfoHttpStore.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoHttpStore.jclass); TransformInfoHttpStore.jinit_2(this, jp1, jp2); this }

TransformInfoHttpStore.jinit_3 <- function(this, jp1, jp2, jp3) {
    invisible(this)
}
TransformInfoHttpStore.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoHttpStore.jclass); TransformInfoHttpStore.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoHttpStore.jvm_getPath_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getStoreName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_getPath_0", TransformInfoHttpStore.jvm_getPath_0)

TransformInfoHttpStore.jvm_getTemplateFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getTemplateFile_0")))
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_getTemplateFilePath_0", TransformInfoHttpStore.jvm_getTemplateFilePath_0)

TransformInfoHttpStore.jvm_getObjectConfigFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getObjectConfigFile_0")))
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_getObjectConfigFilePath_0", TransformInfoHttpStore.jvm_getObjectConfigFilePath_0)

TransformInfoHttpStore.jvm_getDataFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getDataFile_0")))
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_getDataFilePath_0", TransformInfoHttpStore.jvm_getDataFilePath_0)

TransformInfoHttpStore.jvm_setStoreName_1 <- function(this, value) {
        JR.sendSuper(TransformInfoHttpStore.jclass, this, "jm_setStoreName_1", value)
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_setStoreName_1", TransformInfoHttpStore.jvm_setStoreName_1)

TransformInfoHttpStore.jvm_getStoreName_0 <- function(this) {
        return(JR.sendSuper(TransformInfoHttpStore.jclass, this, "jm_getStoreName_0"))
}
JR.defineMethod(TransformInfoHttpStore.jclass, "jm_getStoreName_0", TransformInfoHttpStore.jvm_getStoreName_0)



