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

InsertTemplateCustomizerTransformInfoObjectConfig.jclass <- JR.newClass("InsertTemplateCustomizerTransformInfoObjectConfig", function() NoTemplateTransformInfoObjectConfig.jclass, function() list(),
    list(logUtil = NULL), FALSE)
InsertTemplateCustomizerTransformInfoObjectConfig.jclinitDone <- FALSE
InsertTemplateCustomizerTransformInfoObjectConfig.jclinit <- function() {
    if (!InsertTemplateCustomizerTransformInfoObjectConfig.jclinitDone) {
        InsertTemplateCustomizerTransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertTemplateCustomizerTransformInfoObjectConfig.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1 <- function(this, transformInfoInterface) {
        NoTemplateTransformInfoObjectConfig.jinit_1(this, transformInfoInterface)
        InsertTemplateCustomizerTransformInfoObjectConfig.jfields(this)
    invisible(this)
}
InsertTemplateCustomizerTransformInfoObjectConfig.jnew_1 <- function(jp1) { this <- JR.newObject(InsertTemplateCustomizerTransformInfoObjectConfig.jclass); InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1(this, jp1); this }

InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2 <- function(this, transformInfoInterface, document) {
        NoTemplateTransformInfoObjectConfig.jinit_2(this, transformInfoInterface, document)
        InsertTemplateCustomizerTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InsertTemplateCustomizerTransformInfoObjectConfig.jclass); InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3 <- function(this, transformInfoInterface, name, type) {
        NoTemplateTransformInfoObjectConfig.jinit_3(this, transformInfoInterface, name, type)
        InsertTemplateCustomizerTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
InsertTemplateCustomizerTransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(InsertTemplateCustomizerTransformInfoObjectConfig.jclass); InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

InsertTemplateCustomizerTransformInfoObjectConfig.jvm_set_1 <- function(this, aParentViewName) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Setting: ", JR.str(aParentViewName)), this, "set()")
        }
        document <- JR.send(this, "jm_toXmlDoc_0")
        parentComponentsNodeList <- JR.send(document, "jm_getElementsByTagName_1", JR.get(TransformInfosData.jm_getInstance_0(), "NAME"))
        if (!is.null(parentComponentsNodeList) && JR.send(parentComponentsNodeList, "jm_getLength_0") > 0) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Replacing", this, "set()")
            }
            componentNode <- JR.send(JR.send(JR.send(parentComponentsNodeList, "jm_item_1", 0), "jm_getChildNodes_0"), "jm_item_1", 0)
            if (!is.null(componentNode)) {
                JR.send(document, "jm_removeChild_1", componentNode)
            }
            JR.send(JR.send(parentComponentsNodeList, "jm_item_1", 0), "jm_appendChild_1", JR.send(TransformInfoDomNodeView.jnew_1(aParentViewName), "jm_toXmlNode_1", document))
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Setting", this, "set()")
            }
            objectConfigNode <- JR.send(JR.send(document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
            parentComponentsNode <- JR.send(document, "jm_createElement_1", JR.get(TransformInfosData.jm_getInstance_0(), "NAME"))
            JR.send(objectConfigNode, "jm_appendChild_1", parentComponentsNode)
            transformInfoDomNodeView <- TransformInfoDomNodeView.jnew_1(aParentViewName)
            JR.send(parentComponentsNode, "jm_appendChild_1", JR.send(transformInfoDomNodeView, "jm_toXmlNode_1", document))
        }
}
JR.defineMethod(InsertTemplateCustomizerTransformInfoObjectConfig.jclass, "jm_set_1", InsertTemplateCustomizerTransformInfoObjectConfig.jvm_set_1)



