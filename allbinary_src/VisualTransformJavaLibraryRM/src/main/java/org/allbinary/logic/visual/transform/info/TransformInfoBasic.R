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

#Hack class should not exist
TransformInfoBasic.jclass <- JR.newClass("TransformInfoBasic", function() AbContext.jclass, function() list(TransformInfoHttpInterface.jclass),
    list(storeFrontInterface = NULL), FALSE)
TransformInfoBasic.jclinitDone <- FALSE
TransformInfoBasic.jclinit <- function() {
    if (!TransformInfoBasic.jclinitDone) {
        TransformInfoBasic.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoBasic.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TransformInfoBasic.jinit_3 <- function(this, storeFrontInterface, propertiesHashMap, pageContext) {
        AbContext.jinit_2(this, propertiesHashMap, pageContext)
        TransformInfoBasic.jfields(this)
        this$storeFrontInterface <- storeFrontInterface
    invisible(this)
}
TransformInfoBasic.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoBasic.jclass); TransformInfoBasic.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoBasic.jvm_getStoreName_0 <- function(this) {
        return(JR.send(this$storeFrontInterface, "jm_getName_0"))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getStoreName_0", TransformInfoBasic.jvm_getStoreName_0)

TransformInfoBasic.jvm_log_0 <- function(this) {
        return(JR.get(this$commonStrings, "NOT_IMPLEMENTED"))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_log_0", TransformInfoBasic.jvm_log_0)

TransformInfoBasic.jvm_override_1 <- function(this, hashMap) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_override_1", TransformInfoBasic.jvm_override_1)

TransformInfoBasic.jvm_getName_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getName_0", TransformInfoBasic.jvm_getName_0)

TransformInfoBasic.jvm_getObjectFile_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getObjectFile_0", TransformInfoBasic.jvm_getObjectFile_0)

TransformInfoBasic.jvm_getObject_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getObject_0", TransformInfoBasic.jvm_getObject_0)

TransformInfoBasic.jvm_getObjectConfigInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getObjectConfigInterface_0", TransformInfoBasic.jvm_getObjectConfigInterface_0)

TransformInfoBasic.jvm_setObjectConfigInterface_1 <- function(this, transformInfoObjectConfigInterface) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setObjectConfigInterface_1", TransformInfoBasic.jvm_setObjectConfigInterface_1)

TransformInfoBasic.jvm_getTemplateFilePath_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getTemplateFilePath_0", TransformInfoBasic.jvm_getTemplateFilePath_0)

TransformInfoBasic.jvm_getTemplateFile_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getTemplateFile_0", TransformInfoBasic.jvm_getTemplateFile_0)

TransformInfoBasic.jvm_getTemplate_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getTemplate_0", TransformInfoBasic.jvm_getTemplate_0)

TransformInfoBasic.jvm_getDataFilePath_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getDataFilePath_0", TransformInfoBasic.jvm_getDataFilePath_0)

TransformInfoBasic.jvm_getDataFile_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getDataFile_0", TransformInfoBasic.jvm_getDataFile_0)

TransformInfoBasic.jvm_getDataDocument_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getDataDocument_0", TransformInfoBasic.jvm_getDataDocument_0)

TransformInfoBasic.jvm_setName_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setName_1", TransformInfoBasic.jvm_setName_1)

TransformInfoBasic.jvm_setStoreName_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setStoreName_1", TransformInfoBasic.jvm_setStoreName_1)

TransformInfoBasic.jvm_setObjectFile_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setObjectFile_1", TransformInfoBasic.jvm_setObjectFile_1)

TransformInfoBasic.jvm_setObject_1 <- function(this, anyType) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setObject_1", TransformInfoBasic.jvm_setObject_1)

TransformInfoBasic.jvm_setObjectConfigFile_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setObjectConfigFile_1", TransformInfoBasic.jvm_setObjectConfigFile_1)

TransformInfoBasic.jvm_setTemplateFile_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setTemplateFile_1", TransformInfoBasic.jvm_setTemplateFile_1)

TransformInfoBasic.jvm_setTemplate_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setTemplate_1", TransformInfoBasic.jvm_setTemplate_1)

TransformInfoBasic.jvm_setDataFile_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setDataFile_1", TransformInfoBasic.jvm_setDataFile_1)

TransformInfoBasic.jvm_setData_1 <- function(this, value) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setData_1", TransformInfoBasic.jvm_setData_1)

TransformInfoBasic.jvm_setChild_0 <- function(this) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setChild_0", TransformInfoBasic.jvm_setChild_0)

TransformInfoBasic.jvm_isChild_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_isChild_0", TransformInfoBasic.jvm_isChild_0)

TransformInfoBasic.jvm_getImportUriPath_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getImportUriPath_0", TransformInfoBasic.jvm_getImportUriPath_0)

TransformInfoBasic.jvm_setImportUriPath_1 <- function(this, importUriPath) {
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_setImportUriPath_1", TransformInfoBasic.jvm_setImportUriPath_1)

TransformInfoBasic.jvm_getKey_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getKey_0", TransformInfoBasic.jvm_getKey_0)

TransformInfoBasic.jvm_toVector_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_toVector_0", TransformInfoBasic.jvm_toVector_0)

TransformInfoBasic.jvm_toHashMap_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_toHashMap_0", TransformInfoBasic.jvm_toHashMap_0)

TransformInfoBasic.jvm_getWeblisketSession_0 <- function(this) {
        return(JR.sendSuper(TransformInfoBasic.jclass, this, "jm_getWeblisketSession_0"))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getWeblisketSession_0", TransformInfoBasic.jvm_getWeblisketSession_0)

TransformInfoBasic.jvm_getPageContext_0 <- function(this) {
        return(JR.sendSuper(TransformInfoBasic.jclass, this, "jm_getPageContext_0"))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getPageContext_0", TransformInfoBasic.jvm_getPageContext_0)

TransformInfoBasic.jvm_getPropertiesHashMap_0 <- function(this) {
        return(JR.sendSuper(TransformInfoBasic.jclass, this, "jm_getPropertiesHashMap_0"))
}
JR.defineMethod(TransformInfoBasic.jclass, "jm_getPropertiesHashMap_0", TransformInfoBasic.jvm_getPropertiesHashMap_0)



