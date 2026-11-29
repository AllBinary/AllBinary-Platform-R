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
# package tags.transform.info

TransformInfoTag.jclass <- JR.newClass("TransformInfoTag", function() ModifyTag.jclass, function() list(),
    list(logUtil = NULL, name = NULL, storeName = NULL, objectFile = NULL, anyType = NULL, objectConfigFile = NULL, objectConfig = NULL, templateFile = NULL, template = NULL, dataFile = NULL, data = NULL, type = NULL), FALSE)
TransformInfoTag.jclinitDone <- FALSE
TransformInfoTag.jclinit <- function() {
    if (!TransformInfoTag.jclinitDone) {
        TransformInfoTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformInfoTag.jinit_0 <- function(this) {
        ModifyTag.jinit_1(this, TransformInfoRequestHelperFactory.jnew_0())
        TransformInfoTag.jfields(this)
    invisible(this)
}
TransformInfoTag.jnew_0 <- function() { this <- JR.newObject(TransformInfoTag.jclass); TransformInfoTag.jinit_0(this); this }

TransformInfoTag.jinit_1 <- function(this, tagHelperFactoryInterface) {
        ModifyTag.jinit_1(this, tagHelperFactoryInterface)
        TransformInfoTag.jfields(this)
    invisible(this)
}
TransformInfoTag.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoTag.jclass); TransformInfoTag.jinit_1(this, jp1); this }

TransformInfoTag.jvm_setName_1 <- function(this, value) {
        this$name <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), this$name)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setName_1", TransformInfoTag.jvm_setName_1)

TransformInfoTag.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setStoreName_1", TransformInfoTag.jvm_setStoreName_1)

TransformInfoTag.jvm_setObjectFile_1 <- function(this, value) {
        this$objectFile <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "OBJECTFILENAME"), this$objectFile)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setObjectFile_1", TransformInfoTag.jvm_setObjectFile_1)

TransformInfoTag.jvm_setObject_1 <- function(this, value) {
        this$anyType <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "OBJECT"), this$anyType)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setObject_1", TransformInfoTag.jvm_setObject_1)

TransformInfoTag.jvm_setTemplateFile_1 <- function(this, value) {
        this$templateFile <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATEFILENAME"), this$templateFile)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setTemplateFile_1", TransformInfoTag.jvm_setTemplateFile_1)

TransformInfoTag.jvm_setTemplate_1 <- function(this, value) {
        this$template <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATE"), this$template)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setTemplate_1", TransformInfoTag.jvm_setTemplate_1)

TransformInfoTag.jvm_setDataFile_1 <- function(this, value) {
        this$dataFile <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "DATAFILENAME"), this$dataFile)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setDataFile_1", TransformInfoTag.jvm_setDataFile_1)

TransformInfoTag.jvm_setData_1 <- function(this, value) {
        this$data <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "DATA"), this$data)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setData_1", TransformInfoTag.jvm_setData_1)

TransformInfoTag.jvm_setObjectConfigFile_1 <- function(this, value) {
        this$objectConfigFile <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "OBJECTCONFIGFILENAME"), this$objectConfigFile)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setObjectConfigFile_1", TransformInfoTag.jvm_setObjectConfigFile_1)

TransformInfoTag.jvm_setObjectConfig_1 <- function(this, value) {
        this$objectConfig <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "OBJECTCONFIG"), this$objectConfig)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setObjectConfig_1", TransformInfoTag.jvm_setObjectConfig_1)

TransformInfoTag.jvm_setType_1 <- function(this, value) {
        this$type <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(OutputTypeData.jm_getInstance_0(), "NAME"), this$type)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfoTag type set: ", JR.str(this$type)), this, "setType")
        }
}
JR.defineMethod(TransformInfoTag.jclass, "jm_setType_1", TransformInfoTag.jvm_setType_1)

TransformInfoTag.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_getName_0", TransformInfoTag.jvm_getName_0)

TransformInfoTag.jvm_getObjectFile_0 <- function(this) {
        return(this$objectFile)
}
JR.defineMethod(TransformInfoTag.jclass, "jm_getObjectFile_0", TransformInfoTag.jvm_getObjectFile_0)

TransformInfoTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.sendSuper(TransformInfoTag.jclass, this, "jm_doStartTag_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(ModifyTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoTag.jclass, "jm_doStartTag_0", TransformInfoTag.jvm_doStartTag_0)



