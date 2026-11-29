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
# package org.allbinary.logic.visual.transform.info.objectConfig

GenericStoreTransformInfoObjectConfig.jclass <- JR.newClass("GenericStoreTransformInfoObjectConfig", function() TransformInfoObjectConfig.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL), FALSE)
GenericStoreTransformInfoObjectConfig.jclinitDone <- FALSE
GenericStoreTransformInfoObjectConfig.jclinit <- function() {
    if (!GenericStoreTransformInfoObjectConfig.jclinitDone) {
        GenericStoreTransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericStoreTransformInfoObjectConfig.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GenericStoreTransformInfoObjectConfig.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        TransformInfoObjectConfig.jinit_1(this, transformInfoInterface)
        GenericStoreTransformInfoObjectConfig.jfields(this)
        this$abeClientInformation <- abeClientInformation
    invisible(this)
}
GenericStoreTransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GenericStoreTransformInfoObjectConfig.jclass); GenericStoreTransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

GenericStoreTransformInfoObjectConfig.jinit_3 <- function(this, abeClientInformation, transformInfoInterface, document) {
        TransformInfoObjectConfig.jinit_2(this, transformInfoInterface, document)
        GenericStoreTransformInfoObjectConfig.jfields(this)
        this$abeClientInformation <- abeClientInformation
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
GenericStoreTransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GenericStoreTransformInfoObjectConfig.jclass); GenericStoreTransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

GenericStoreTransformInfoObjectConfig.jinit_4 <- function(this, abeClientInformation, transformInfoInterface, name, type) {
        TransformInfoObjectConfig.jinit_3(this, transformInfoInterface, name, type)
        GenericStoreTransformInfoObjectConfig.jfields(this)
        this$abeClientInformation <- abeClientInformation
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
GenericStoreTransformInfoObjectConfig.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GenericStoreTransformInfoObjectConfig.jclass); GenericStoreTransformInfoObjectConfig.jinit_4(this, jp1, jp2, jp3, jp4); this }

GenericStoreTransformInfoObjectConfig.jvm_generate_1 <- function(this, objectConfigDocument) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "TransformInfo: ")
            if (!is.null(JR.send(this, "jm_getTransformInfoInterface_0"))) {
                JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))
            } else {
                JR.send(stringBuffer, "jm_append_1", "No Owner!?#@")
            }
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "generate()")
        }
        transformInfoHttpStoreInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        objectConfigDocumentString <- XmlDocumentHelper.jm_toString_1(objectConfigDocument)
        replaceHashMap <- JR.send(this, "jm_createReplaceHashMap_2", transformInfoHttpStoreInterface, objectConfigDocumentString)
        return(JR.send(this, "jm_generate_2", objectConfigDocumentString, replaceHashMap))
}
JR.defineMethod(GenericStoreTransformInfoObjectConfig.jclass, "jm_generate_1", GenericStoreTransformInfoObjectConfig.jvm_generate_1)

GenericStoreTransformInfoObjectConfig.jvm_createReplaceHashMap_2 <- function(this, transformInfoHttpStoreInterface, objectConfigDocumentString) {
        storeName <- JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0")
        hashMap <- JR.send(this, "jm_createHashMap_2", transformInfoHttpStoreInterface, objectConfigDocumentString)
        transformInfoObjectConfigData <- TransformInfoObjectConfigData.jm_getInstance_0()
        JR.send(hashMap, "jm_put_2", JR.concat(JR.str(JR.get(transformInfoObjectConfigData, "VARKEY")), JR.str(JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))), storeName)
        pageName <- JR.send(TransformTemplateCustomizerUtil.jm_getInstance_0(), "jm_getPageNameHack_2", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"), storeName)
        JR.send(hashMap, "jm_put_2", JR.concat(JR.str(JR.get(transformInfoObjectConfigData, "VARKEY")), JR.str(JR.get(TransformInfoData.jm_getInstance_0(), "PARTIAL"))), pageName)
        return(hashMap)
}
JR.defineMethod(GenericStoreTransformInfoObjectConfig.jclass, "jm_createReplaceHashMap_2", GenericStoreTransformInfoObjectConfig.jvm_createReplaceHashMap_2)

GenericStoreTransformInfoObjectConfig.jvm_createHashMap_2 <- function(this, transformInfoHttpStoreInterface, objectConfigDocumentString) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        storeName <- JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0")
        propertiesHashMap <- JR.send(transformInfoHttpStoreInterface, "jm_getPropertiesHashMap_0")
        templateNameOverride <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", JR.send(propertiesHashMap, "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "PARTIAL")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("TemplateNameOverride: ", JR.str(templateNameOverride)), this, "generate()")
        }
        templateNameStringBuffer <- StringMaker.jnew_0()
        JR.send(templateNameStringBuffer, "jm_append_1", storeName)
        JR.send(templateNameStringBuffer, "jm_append_1", templateNameOverride)
        JR.send(templateNameStringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(templateNameStringBuffer, "jm_append_1", RootTransformInfoData.jstatic_NAME())
        templateNameKey <- JR.concat(JR.str(JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "VARKEY")), JR.str(JR.get(TransformInfoData.jm_getInstance_0(), "OWNER")))
        if (JR.indexOf(objectConfigDocumentString, templateNameKey) != JR.i32(-1)) {
            templateInterface <- JR.send(TransformTemplateFactory.jm_getInstance_0(), "jm_getInstance_4", this$abeClientInformation, JR.toString(templateNameStringBuffer), JR.send(transformInfoHttpStoreInterface, "jm_getPropertiesHashMap_0"), JR.send(transformInfoHttpStoreInterface, "jm_getPageContext_0"))
            selectedTemplate <- JR.send(templateInterface, "jm_getName_0")
            JR.send(hashMap, "jm_put_2", templateNameKey, selectedTemplate)
        }
        return(hashMap)
}
JR.defineMethod(GenericStoreTransformInfoObjectConfig.jclass, "jm_createHashMap_2", GenericStoreTransformInfoObjectConfig.jvm_createHashMap_2)

GenericStoreTransformInfoObjectConfig.jvm_generate_2 <- function(this, objectConfigDocumentString, hashMap) {
        replace <- Replace.jnew_1(hashMap)
        newObjectConfigDocument <- DomDocumentHelper.jm_create_1(JR.send(replace, "jm_all_1", objectConfigDocumentString))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Final ObjectConfig: ", JR.str(XmlDocumentHelper.jm_toString_1(newObjectConfigDocument))), this, "generate()")
        }
        return(newObjectConfigDocument)
}
JR.defineMethod(GenericStoreTransformInfoObjectConfig.jclass, "jm_generate_2", GenericStoreTransformInfoObjectConfig.jvm_generate_2)



