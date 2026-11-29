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
# package views.business.context.modules.storefront.customizer.template.objectConfig

NoTemplateTransformInfoObjectConfig.jclass <- JR.newClass("NoTemplateTransformInfoObjectConfig", function() TransformInfoObjectConfig.jclass, function() list(),
    list(logUtil = NULL), FALSE)
NoTemplateTransformInfoObjectConfig.jclinitDone <- FALSE
NoTemplateTransformInfoObjectConfig.jclinit <- function() {
    if (!NoTemplateTransformInfoObjectConfig.jclinitDone) {
        NoTemplateTransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoTemplateTransformInfoObjectConfig.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NoTemplateTransformInfoObjectConfig.jinit_1 <- function(this, transformInfoInterface) {
        TransformInfoObjectConfig.jinit_1(this, transformInfoInterface)
        NoTemplateTransformInfoObjectConfig.jfields(this)
    invisible(this)
}
NoTemplateTransformInfoObjectConfig.jnew_1 <- function(jp1) { this <- JR.newObject(NoTemplateTransformInfoObjectConfig.jclass); NoTemplateTransformInfoObjectConfig.jinit_1(this, jp1); this }

NoTemplateTransformInfoObjectConfig.jinit_2 <- function(this, transformInfoInterface, document) {
        TransformInfoObjectConfig.jinit_2(this, transformInfoInterface, document)
        NoTemplateTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
NoTemplateTransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(NoTemplateTransformInfoObjectConfig.jclass); NoTemplateTransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

NoTemplateTransformInfoObjectConfig.jinit_3 <- function(this, transformInfoInterface, name, type) {
        TransformInfoObjectConfig.jinit_3(this, transformInfoInterface, name, type)
        NoTemplateTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
NoTemplateTransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(NoTemplateTransformInfoObjectConfig.jclass); NoTemplateTransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

NoTemplateTransformInfoObjectConfig.jvm_generate_1 <- function(this, objectConfigDocument) {
        docString <- XmlDocumentHelper.jm_toString_1(objectConfigDocument)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Initial ObjectConfig: ", JR.str(docString)), this, "generate()")
        }
        storeName <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")
        viewName <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0")
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        VARKEY <- JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "VARKEY")
        JR.send(hashMap, "jm_put_2", JR.concat(JR.str(VARKEY), JR.str(JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))), storeName)
        JR.send(hashMap, "jm_put_2", JR.concat(JR.str(VARKEY), JR.str(JR.get(TransformInfoData.jm_getInstance_0(), "OWNER"))), viewName)
        pageName <- JR.send(TransformTemplateCustomizerUtil.jm_getInstance_0(), "jm_getPageNameHack_2", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"), JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
        JR.send(hashMap, "jm_put_2", JR.concat(JR.str(VARKEY), JR.str(JR.get(TransformInfoData.jm_getInstance_0(), "PARTIAL"))), pageName)
        replace <- Replace.jnew_1(hashMap)
        newObjectConfigDocument <- DomDocumentHelper.jm_create_1(JR.send(replace, "jm_all_1", docString))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Final ObjectConfig: ", JR.str(XmlDocumentHelper.jm_toString_1(newObjectConfigDocument))), this, "generate()")
        }
        return(newObjectConfigDocument)
}
JR.defineMethod(NoTemplateTransformInfoObjectConfig.jclass, "jm_generate_1", NoTemplateTransformInfoObjectConfig.jvm_generate_1)



