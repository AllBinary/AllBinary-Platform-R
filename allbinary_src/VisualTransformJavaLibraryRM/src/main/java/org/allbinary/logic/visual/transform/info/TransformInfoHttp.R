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

TransformInfoHttp.jclass <- JR.newClass("TransformInfoHttp", function() TransformInfo.jclass, function() list(TransformInfoHttpInterface.jclass),
    list(logUtil = NULL, abContext = NULL), FALSE)
TransformInfoHttp.jclinitDone <- FALSE
TransformInfoHttp.jclinit <- function() {
    if (!TransformInfoHttp.jclinitDone) {
        TransformInfoHttp.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttp.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TransformInfoHttp.jinit_3 <- function(this, jp1, jp2, jp3) {
    invisible(this)
}
TransformInfoHttp.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoHttp.jclass); TransformInfoHttp.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoHttp.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        TransformInfo.jinit_0(this)
        TransformInfoHttp.jfields(this)
        this$abContext <- AbContext.jnew_2(propertiesHashMap, pageContext)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, "Constructor(HashMap, PageContext)")
        }
        JR.send(this, "jm_set_1", propertiesHashMap)
    invisible(this)
}
TransformInfoHttp.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoHttp.jclass); TransformInfoHttp.jinit_2(this, jp1, jp2); this }

TransformInfoHttp.jinit_1 <- function(this, parentViewOfThisTransformInfoInterface) {
        TransformInfo.jinit_0(this)
        TransformInfoHttp.jfields(this)
        this$abContext <- AbContext.jnew_2(JR.send(parentViewOfThisTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(parentViewOfThisTransformInfoInterface, "jm_getPageContext_0"))
    invisible(this)
}
TransformInfoHttp.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoHttp.jclass); TransformInfoHttp.jinit_1(this, jp1); this }

TransformInfoHttp.jvm_set_1 <- function(this, hashMap) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties HashMap: ", JR.str(JR.toString(hashMap))), this, "set()")
        }
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        JR.send(this, "jm_setName_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "NAME")))
        JR.send(this, "jm_setStoreName_1", JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
        JR.send(this, "jm_setObjectFile_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTFILENAME")))
        JR.send(this, "jm_setObject_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECT")))
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        objectConfigString <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIG"))
        if (JR.send(stringValidationUtil, "jm_isValidRequired_3", objectConfigString, 10, AbSqlData.jstatic_MAXBLOB())) {
            JR.send(this, "jm_setObjectConfig_1", objectConfigString)
        } else {
            JR.send(this, "jm_setObjectConfig_1", JR.toString(TransformInfoObjectConfig.jnew_1(this)))
        }
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIGFILENAME")))) {
            JR.send(this, "jm_setObjectConfigFile_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIGFILENAME")))
        }
        JR.send(this, "jm_setTemplateFile_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "TEMPLATEFILENAME")))
        JR.send(this, "jm_setTemplate_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "TEMPLATE")))
        JR.send(this, "jm_setDataFile_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "DATAFILENAME")))
        JR.send(this, "jm_setData_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "DATA")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_log_0"), this, "set()")
        }
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_set_1", TransformInfoHttp.jvm_set_1)

TransformInfoHttp.jvm_getWeblisketSession_0 <- function(this) {
        return(JR.send(this$abContext, "jm_getWeblisketSession_0"))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getWeblisketSession_0", TransformInfoHttp.jvm_getWeblisketSession_0)

TransformInfoHttp.jvm_getPageContext_0 <- function(this) {
        return(JR.send(this$abContext, "jm_getPageContext_0"))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getPageContext_0", TransformInfoHttp.jvm_getPageContext_0)

TransformInfoHttp.jvm_getPropertiesHashMap_0 <- function(this) {
        return(JR.send(this$abContext, "jm_getPropertiesHashMap_0"))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getPropertiesHashMap_0", TransformInfoHttp.jvm_getPropertiesHashMap_0)

TransformInfoHttp.jvm_getTemplateFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))), JR.send(this, "jm_getTemplateFile_0")))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getTemplateFilePath_0", TransformInfoHttp.jvm_getTemplateFilePath_0)

TransformInfoHttp.jvm_getObjectConfigFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))), JR.send(this, "jm_getObjectConfigFile_0")))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getObjectConfigFilePath_0", TransformInfoHttp.jvm_getObjectConfigFilePath_0)

TransformInfoHttp.jvm_getDataFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))), JR.send(this, "jm_getDataFile_0")))
}
JR.defineMethod(TransformInfoHttp.jclass, "jm_getDataFilePath_0", TransformInfoHttp.jvm_getDataFilePath_0)



