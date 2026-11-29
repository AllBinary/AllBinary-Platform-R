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

TransformInfoPropertiesFactory.jclass <- JR.newClass("TransformInfoPropertiesFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoPropertiesFactory.jcell_instance <- NULL
TransformInfoPropertiesFactory.jclinitDone <- FALSE
TransformInfoPropertiesFactory.jclinit <- function() {
    if (!TransformInfoPropertiesFactory.jclinitDone) {
        TransformInfoPropertiesFactory.jclinitDone <<- TRUE
        TransformInfoPropertiesFactory.jcell_instance <<- TransformInfoPropertiesFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoPropertiesFactory.jstatic_instance <- function() { TransformInfoPropertiesFactory.jclinit(); TransformInfoPropertiesFactory.jcell_instance }
TransformInfoPropertiesFactory.jsetstatic_instance <- function(jvalue) { TransformInfoPropertiesFactory.jclinit(); TransformInfoPropertiesFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoPropertiesFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoPropertiesFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoPropertiesFactory.jfields(this)
    invisible(this)
}
TransformInfoPropertiesFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoPropertiesFactory.jclass); TransformInfoPropertiesFactory.jinit_0(this); this }

TransformInfoPropertiesFactory.jm_getInstance_0 <- function() {
        return(TransformInfoPropertiesFactory.jstatic_instance())
}

TransformInfoPropertiesFactory.jvm_getInstance_1 <- function(this, node) {
        transformInfoChildNodeList <- JR.send(node, "jm_getChildNodes_0")
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        attributes <- JR.send(node, "jm_getAttributes_0")
        attrNode <- JR.send(attributes, "jm_getNamedItem_1", JR.get(transformInfoData, "NAME"))
        name <- JR.send(attrNode, "jm_getValue_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), " View Name: ")), JR.str(name)), this, "toTransformInfoPropertiesHashMap()")
        }
        labelNode <- DomSearchHelper.jm_getNodeNoThrow_2(JR.get(transformInfoData, "LABEL"), transformInfoChildNodeList)
        label <- DomNodeHelper.jm_getTextNodesValue_1(labelNode)
        if (is.null(label)) {
            label <- name
        }
        descriptionNode <- DomSearchHelper.jm_getNode_2(JR.get(transformInfoData, "DESCRIPTION"), transformInfoChildNodeList)
        description <- DomNodeHelper.jm_getTextNodesValue_1(descriptionNode)
        objectFileNode <- DomSearchHelper.jm_getNode_2(JR.get(transformInfoData, "OBJECTFILENAME"), transformInfoChildNodeList)
        objectFileName <- DomNodeHelper.jm_getTextNodeValue_1(objectFileNode)
        objectConfigFileNode <- DomSearchHelper.jm_getNode_2(JR.get(transformInfoData, "OBJECTCONFIGFILENAME"), transformInfoChildNodeList)
        objectConfigFileName <- DomNodeHelper.jm_getTextNodeValue_1(objectConfigFileNode)
        templateFileNode <- DomSearchHelper.jm_getNode_2(JR.get(transformInfoData, "TEMPLATEFILENAME"), transformInfoChildNodeList)
        templateFileName <- DomNodeHelper.jm_getTextNodeValue_1(templateFileNode)
        transformInfoProperties <- TransformInfoProperties.jnew_6(name, label, description, objectFileName, objectConfigFileName, templateFileName)
        return(transformInfoProperties)
}
JR.defineMethod(TransformInfoPropertiesFactory.jclass, "jm_getInstance_1", TransformInfoPropertiesFactory.jvm_getInstance_1)



