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
# package views.compound.objectConfig

CompoundContextTransformInfoObjectConfig.jclass <- JR.newClass("CompoundContextTransformInfoObjectConfig", function() GenericStoreTransformInfoObjectConfig.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CompoundContextTransformInfoObjectConfig.jclinitDone <- FALSE
CompoundContextTransformInfoObjectConfig.jclinit <- function() {
    if (!CompoundContextTransformInfoObjectConfig.jclinitDone) {
        CompoundContextTransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundContextTransformInfoObjectConfig.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CompoundContextTransformInfoObjectConfig.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        GenericStoreTransformInfoObjectConfig.jinit_2(this, abeClientInformation, transformInfoInterface)
        CompoundContextTransformInfoObjectConfig.jfields(this)
    invisible(this)
}
CompoundContextTransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundContextTransformInfoObjectConfig.jclass); CompoundContextTransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

CompoundContextTransformInfoObjectConfig.jinit_3 <- function(this, abeClientInformation, transformInfoInterface, document) {
        GenericStoreTransformInfoObjectConfig.jinit_3(this, abeClientInformation, transformInfoInterface, document)
        CompoundContextTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
CompoundContextTransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CompoundContextTransformInfoObjectConfig.jclass); CompoundContextTransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

CompoundContextTransformInfoObjectConfig.jinit_4 <- function(this, abeClientInformation, transformInfoInterface, name, type) {
        GenericStoreTransformInfoObjectConfig.jinit_4(this, abeClientInformation, transformInfoInterface, name, type)
        CompoundContextTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
CompoundContextTransformInfoObjectConfig.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CompoundContextTransformInfoObjectConfig.jclass); CompoundContextTransformInfoObjectConfig.jinit_4(this, jp1, jp2, jp3, jp4); this }

CompoundContextTransformInfoObjectConfig.jvm_get_0 <- function(this) {
        storeName <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        templateNameOverride <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "PARTIAL")))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", storeName)
        JR.send(stringBuffer, "jm_append_1", templateNameOverride)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", RootTransformInfoData.jstatic_NAME())
        rootComponentInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, JR.toString(stringBuffer), JR.send(this, "jm_getTransformInfoInterface_0"))
        viewVector <- JR.send(this, "jm_getTransformDomNodes_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Root View Called with: ", JR.str(JR.send(viewVector, "jm_size_0"))), this, "get(transformInfoInterface)")
        }
        rootView <- JR.send(rootComponentInterface, "jm_view_0")
        startXMLHeader <- "<xsl:text disable-output-escaping=\"yes\" ><![CDATA["
        endXMLHeader <- "]]></xsl:text>"
        size <- JR.send(viewVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            objectConfigTransformInfoDomNode <- JR.send(viewVector, "jm_get_1", index)
            templateKey <- JR.send(objectConfigTransformInfoDomNode, "jm_getReplaceKey_0")
            componentInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, JR.send(JR.send(objectConfigTransformInfoDomNode, "jm_getTransformInfoInterface_0"), "jm_getName_0"), JR.send(this, "jm_getTransformInfoInterface_0"))
            replacementViewString <- JR.send(componentInterface, "jm_view_0")
            replacementViewString <- DocumentToNode.jm_convertDocumentToNodeString_1(replacementViewString)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", startXMLHeader)
            JR.send(stringBuffer, "jm_append_1", replacementViewString)
            JR.send(stringBuffer, "jm_append_1", endXMLHeader)
            templateValue <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Replacing: ")
                JR.send(stringBuffer, "jm_append_1", templateKey)
                JR.send(stringBuffer, "jm_append_1", " with ")
                JR.send(stringBuffer, "jm_append_1", templateValue)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "get()")
            }
            replace <- Replace.jnew_2(templateKey, templateValue)
            rootView <- JR.send(replace, "jm_all_1", rootView)
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("End: Result of a compound view: ", JR.str(rootView)), this, "get()")
        }
        return(rootView)
}
JR.defineMethod(CompoundContextTransformInfoObjectConfig.jclass, "jm_get_0", CompoundContextTransformInfoObjectConfig.jvm_get_0)

CompoundContextTransformInfoObjectConfig.jvm_createInputStream_0 <- function(this) {
        completeTemplateViewBytes <- JR.getBytes(JR.send(this, "jm_get_0"))
        bais <- ByteArrayInputStream.jnew_1(completeTemplateViewBytes)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Template: ", JR.str(JR.newString(completeTemplateViewBytes))), this, "createInputStream()")
        }
        return(bais)
}
JR.defineMethod(CompoundContextTransformInfoObjectConfig.jclass, "jm_createInputStream_0", CompoundContextTransformInfoObjectConfig.jvm_createInputStream_0)



