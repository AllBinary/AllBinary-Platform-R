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

TransformInfoHttpSearch.jclass <- JR.newClass("TransformInfoHttpSearch", function() TransformInfoHttp.jclass, function() list(),
    list(), FALSE)
TransformInfoHttpSearch.jclinitDone <- FALSE
TransformInfoHttpSearch.jclinit <- function() {
    if (!TransformInfoHttpSearch.jclinitDone) {
        TransformInfoHttpSearch.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpSearch.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoHttpSearch.jinit_1 <- function(this, searchRequest) {
        TransformInfoHttp.jinit_2(this, JR.send(searchRequest, "jm_getPropertiesHashMap_0"), JR.send(searchRequest, "jm_getPageContext_0"))
        TransformInfoHttpSearch.jfields(this)
        if (!is.null(JR.send(JR.send(searchRequest, "jm_getStoreFront_0"), "jm_getName_0"))) {
            JR.send(this, "jm_setStoreName_1", JR.send(JR.send(searchRequest, "jm_getStoreFront_0"), "jm_getName_0"))
        } else {
            JR.send(this, "jm_setStoreName_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
        dataFileName <- JR.send(searchRequest, "jm_getXslFile_0")
        JR.send(this, "jm_setTemplateFile_1", dataFileName)
    invisible(this)
}
TransformInfoHttpSearch.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoHttpSearch.jclass); TransformInfoHttpSearch.jinit_1(this, jp1); this }

TransformInfoHttpSearch.jvm_getPath_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getStoreName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformInfoHttpSearch.jclass, "jm_getPath_0", TransformInfoHttpSearch.jvm_getPath_0)

TransformInfoHttpSearch.jvm_getTemplateFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getTemplateFile_0")))
}
JR.defineMethod(TransformInfoHttpSearch.jclass, "jm_getTemplateFilePath_0", TransformInfoHttpSearch.jvm_getTemplateFilePath_0)

TransformInfoHttpSearch.jvm_getObjectConfigFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getObjectConfigFile_0")))
}
JR.defineMethod(TransformInfoHttpSearch.jclass, "jm_getObjectConfigFilePath_0", TransformInfoHttpSearch.jvm_getObjectConfigFilePath_0)

TransformInfoHttpSearch.jvm_getDataFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.send(this, "jm_getPath_0"), JR.send(this, "jm_getDataFile_0")))
}
JR.defineMethod(TransformInfoHttpSearch.jclass, "jm_getDataFilePath_0", TransformInfoHttpSearch.jvm_getDataFilePath_0)



