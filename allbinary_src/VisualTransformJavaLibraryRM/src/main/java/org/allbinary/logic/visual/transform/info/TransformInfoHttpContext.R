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

TransformInfoHttpContext.jclass <- JR.newClass("TransformInfoHttpContext", function() TransformInfoHttp.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoHttpContext.jclinitDone <- FALSE
TransformInfoHttpContext.jclinit <- function() {
    if (!TransformInfoHttpContext.jclinitDone) {
        TransformInfoHttpContext.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpContext.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoHttpContext.jinit_3 <- function(this, databaseHashMap, propertiesHashMap, pageContext) {
        TransformInfoHttp.jinit_3(this, databaseHashMap, propertiesHashMap, pageContext)
        TransformInfoHttpContext.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Database HashMap: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(databaseHashMap))
            JR.send(stringBuffer, "jm_append_1", "\nProperties HashMap: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(propertiesHashMap))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setStoreName_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    invisible(this)
}
TransformInfoHttpContext.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoHttpContext.jclass); TransformInfoHttpContext.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoHttpContext.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        TransformInfoHttp.jinit_2(this, propertiesHashMap, pageContext)
        TransformInfoHttpContext.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setStoreName_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    invisible(this)
}
TransformInfoHttpContext.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoHttpContext.jclass); TransformInfoHttpContext.jinit_2(this, jp1, jp2); this }

TransformInfoHttpContext.jvm_getPath_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "INSTALLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getStoreName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformInfoHttpContext.jclass, "jm_getPath_0", TransformInfoHttpContext.jvm_getPath_0)

TransformInfoHttpContext.jvm_getTemplateFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getTemplateFile_0")))
}
JR.defineMethod(TransformInfoHttpContext.jclass, "jm_getTemplateFilePath_0", TransformInfoHttpContext.jvm_getTemplateFilePath_0)

TransformInfoHttpContext.jvm_getObjectConfigFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getObjectConfigFile_0")))
}
JR.defineMethod(TransformInfoHttpContext.jclass, "jm_getObjectConfigFilePath_0", TransformInfoHttpContext.jvm_getObjectConfigFilePath_0)

TransformInfoHttpContext.jvm_getDataFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getDataFile_0")))
}
JR.defineMethod(TransformInfoHttpContext.jclass, "jm_getDataFilePath_0", TransformInfoHttpContext.jvm_getDataFilePath_0)



