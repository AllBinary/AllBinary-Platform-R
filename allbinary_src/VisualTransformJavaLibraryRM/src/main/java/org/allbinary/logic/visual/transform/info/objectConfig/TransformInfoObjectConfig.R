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

TransformInfoObjectConfig.jclass <- JR.newClass("TransformInfoObjectConfig", function() JObject.jclass, function() list(TransformInfoObjectConfigInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, ownerTransformInfoInterface = NULL, document = NULL, outputTypeName = NULL), FALSE)
TransformInfoObjectConfig.jclinitDone <- FALSE
TransformInfoObjectConfig.jclinit <- function() {
    if (!TransformInfoObjectConfig.jclinitDone) {
        TransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoObjectConfig.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformInfoObjectConfig.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    TransformInfoObjectConfig.jfields(this)
        this$ownerTransformInfoInterface <- transformInfoInterface
        JR.send(this, "jm_createDocument_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "TransformInfo: ")
            if (!is.null(this$ownerTransformInfoInterface)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$ownerTransformInfoInterface, "jm_getName_0"))
            } else {
                JR.send(stringBuffer, "jm_append_1", "No Owner!?#@")
            }
            JR.send(stringBuffer, "jm_append_1", "\nConstructed with document: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_toString_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface)")
        }
    invisible(this)
}
TransformInfoObjectConfig.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoObjectConfig.jclass); TransformInfoObjectConfig.jinit_1(this, jp1); this }

TransformInfoObjectConfig.jinit_2 <- function(this, transformInfoInterface, document) {
    JObject.jinit_0(this)
    TransformInfoObjectConfig.jfields(this)
        this$ownerTransformInfoInterface <- transformInfoInterface
        this$document <- document
        node <- DomSearchHelper.jm_getNodeNoThrow_2(JR.get(OutputTypeData.jm_getInstance_0(), "NAME"), JR.send(JR.send(this, "jm_getRootNode_0"), "jm_getChildNodes_0"))
        if (!is.null(node)) {
            JR.send(this, "jm_setOutputTypeName_1", DomNodeHelper.jm_getTextNodeValue_1(node))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "TransformInfo: ")
            if (!is.null(this$ownerTransformInfoInterface)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$ownerTransformInfoInterface, "jm_getName_0"))
            } else {
                JR.send(stringBuffer, "jm_append_1", "No Owner!?#@")
            }
            JR.send(stringBuffer, "jm_append_1", "\nConstructed with document: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_toString_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface, Document)")
        }
    invisible(this)
}
TransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoObjectConfig.jclass); TransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

TransformInfoObjectConfig.jinit_3 <- function(this, transformInfoInterface, name, type) {
    JObject.jinit_0(this)
    TransformInfoObjectConfig.jfields(this)
        this$ownerTransformInfoInterface <- transformInfoInterface
        JR.send(this, "jm_createDocument_0")
        configNameAttr <- JR.send(this$document, "jm_createAttribute_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME"))
        JR.send(configNameAttr, "jm_setValue_1", name)
        objectConfigNode <- JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
        JR.send(objectConfigNode, "jm_appendChild_1", configNameAttr)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "TransformInfo: ")
            if (!is.null(this$ownerTransformInfoInterface)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$ownerTransformInfoInterface, "jm_getName_0"))
            } else {
                JR.send(stringBuffer, "jm_append_1", "No Owner!?#@")
            }
            JR.send(stringBuffer, "jm_append_1", "\nConstructed with document: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_toString_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface, name, type)")
        }
    invisible(this)
}
TransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoObjectConfig.jclass); TransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoObjectConfig.jvm_createDocument_0 <- function(this) {
        this$document <- DomDocumentHelper.jm_create_0()
        objectConfigNode <- JR.send(this$document, "jm_createElement_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME"))
        JR.send(this$document, "jm_appendChild_1", objectConfigNode)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_createDocument_0", TransformInfoObjectConfig.jvm_createDocument_0)

TransformInfoObjectConfig.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$ownerTransformInfoInterface)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransformInfoInterface_0", TransformInfoObjectConfig.jvm_getTransformInfoInterface_0)

TransformInfoObjectConfig.jvm_toXmlDoc_0 <- function(this) {
        return(this$document)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_toXmlDoc_0", TransformInfoObjectConfig.jvm_toXmlDoc_0)

TransformInfoObjectConfig.jvm_setDocument_1 <- function(this, document) {
        this$document <- document
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_setDocument_1", TransformInfoObjectConfig.jvm_setDocument_1)

TransformInfoObjectConfig.jvm_containsView_1 <- function(this, transformInfoInterface) {
        objectConfigNode <- JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
        viewNodeList <- JR.send(objectConfigNode, "jm_getChildNodes_0")
        numberOfViews <- JR.send(viewNodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfViews) {
            viewNode <- JR.send(viewNodeList, "jm_item_1", index)
            viewAttributes <- JR.send(viewNode, "jm_getAttributes_0")
            attrNode <- JR.send(viewAttributes, "jm_getNamedItem_1", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"))
            if (JR.send(JR.send(transformInfoInterface, "jm_getName_0"), "jm_compareTo_1", JR.send(attrNode, "jm_getValue_0")) == 0) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_containsView_1", TransformInfoObjectConfig.jvm_containsView_1)

TransformInfoObjectConfig.jvm_getTemplateAttributes_0 <- function(this) {
        componentNode <- JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
        return(JR.send(componentNode, "jm_getAttributes_0"))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTemplateAttributes_0", TransformInfoObjectConfig.jvm_getTemplateAttributes_0)

TransformInfoObjectConfig.jvm_getName_0 <- function(this) {
        attrNode <- JR.send(JR.send(this, "jm_getTemplateAttributes_0"), "jm_getNamedItem_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME"))
        return(JR.send(attrNode, "jm_getValue_0"))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getName_0", TransformInfoObjectConfig.jvm_getName_0)

TransformInfoObjectConfig.jvm_setName_1 <- function(this, name) {
        attrNode <- JR.send(JR.send(this, "jm_getTemplateAttributes_0"), "jm_getNamedItem_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME"))
        JR.send(attrNode, "jm_setValue_1", name)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_setName_1", TransformInfoObjectConfig.jvm_setName_1)

TransformInfoObjectConfig.jvm_getNodeVector_1 <- function(this, nodeName) {
        componentsNodeList <- JR.send(this$document, "jm_getElementsByTagName_1", nodeName)
        if (!is.null(componentsNodeList) && JR.send(componentsNodeList, "jm_getLength_0") > 0) {
            viewNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), JR.send(JR.send(componentsNodeList, "jm_item_1", 0), "jm_getChildNodes_0"))
            numberOfViews <- JR.send(viewNodeVector, "jm_size_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Number Of ")
                JR.send(stringBuffer, "jm_append_1", nodeName)
                JR.send(stringBuffer, "jm_append_1", " Nodes: ")
                JR.send(stringBuffer, "jm_appendint_1", numberOfViews)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "getNodeVector(nodename)")
            }
            return(viewNodeVector)
        }
        return(BasicArrayListD.jnew_0())
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getNodeVector_1", TransformInfoObjectConfig.jvm_getNodeVector_1)

TransformInfoObjectConfig.jvm_getTransformDomNodes_1 <- function(this, nodeName) {
        viewVector <- BasicArrayListD.jnew_0()
        viewNodeVector <- JR.send(this, "jm_getNodeVector_1", nodeName)
        size <- JR.send(viewNodeVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            viewNode <- JR.send(viewNodeVector, "jm_get_1", index)
            JR.send(viewVector, "jm_add_1", TransformInfoDomNode.jnew_1(viewNode))
                index <- JR.i32(index + 1)
            }
        }
        return(viewVector)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransformDomNodes_1", TransformInfoObjectConfig.jvm_getTransformDomNodes_1)

TransformInfoObjectConfig.jvm_getTransforms_1 <- function(this, nodeName) {
        viewVector <- BasicArrayListD.jnew_0()
        viewNodeVector <- JR.send(this, "jm_getNodeVector_1", nodeName)
        size <- JR.send(viewNodeVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            viewNode <- JR.send(viewNodeVector, "jm_get_1", index)
            JR.send(viewVector, "jm_add_1", JR.send(TransformInfoDomNode.jnew_1(viewNode), "jm_getTransformInfoInterface_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(viewVector)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransforms_1", TransformInfoObjectConfig.jvm_getTransforms_1)

TransformInfoObjectConfig.jvm_getTransformsGroup_1 <- function(this, group) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Started: ", JR.str(group)), this, "getTransformsGroup()")
        }
        viewVector <- BasicArrayListD.jnew_0()
        GROUP <- JR.get(TransformInfosData.jm_getInstance_0(), "GROUP")
        componentsNodeList <- JR.send(this$document, "jm_getElementsByTagName_1", GROUP)
        if (!is.null(componentsNodeList) && JR.send(componentsNodeList, "jm_getLength_0") > 0) {
            componentsNode <- JR.send(componentsNodeList, "jm_item_1", 0)
            length <- JR.send(componentsNodeList, "jm_getLength_0")
            {
                index <- 0
                while (index < length) {
                node <- JR.send(componentsNodeList, "jm_item_1", index)
                attributes <- JR.send(node, "jm_getAttributes_0")
                attrNode <- JR.send(attributes, "jm_getNamedItem_1", GROUP)
                value <- JR.send(attrNode, "jm_getValue_0")
                if (JR.compareTo(value, group) == 0) {
                    componentsNode <- node
                    break
                }
                    index <- JR.i32(index + 1)
                }
            }
            viewNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), JR.send(componentsNode, "jm_getChildNodes_0"))
            numberOfViews <- JR.send(viewNodeVector, "jm_size_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Nodes: ", JR.str(numberOfViews)), this, "getTransformsGroup()")
            }
            size <- JR.send(viewNodeVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                viewNode <- JR.send(viewNodeVector, "jm_get_1", index)
                JR.send(viewVector, "jm_add_1", TransformInfoDomNode.jnew_1(viewNode))
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                if (is.null(componentsNodeList)) {
                    JR.send(this$logUtil, "jm_putF_3", "Number Of Nodes: NULL", this, "getTransformsGroup()")
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "Number Of Nodes: 0", this, "getTransformsGroup()")
                }
            }
        }
        return(viewVector)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransformsGroup_1", TransformInfoObjectConfig.jvm_getTransformsGroup_1)

TransformInfoObjectConfig.jvm_getTransformDomNodes_0 <- function(this) {
        return(JR.send(this, "jm_getTransformDomNodes_1", JR.get(TransformInfosData.jm_getInstance_0(), "GROUP")))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransformDomNodes_0", TransformInfoObjectConfig.jvm_getTransformDomNodes_0)

TransformInfoObjectConfig.jvm_getTransforms_0 <- function(this) {
        return(JR.send(this, "jm_getTransforms_1", JR.get(TransformInfosData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getTransforms_0", TransformInfoObjectConfig.jvm_getTransforms_0)

TransformInfoObjectConfig.jvm_getGroupTransforms_0 <- function(this) {
        return(JR.send(this, "jm_getTransforms_1", JR.get(TransformInfosData.jm_getInstance_0(), "GROUP")))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getGroupTransforms_0", TransformInfoObjectConfig.jvm_getGroupTransforms_0)

TransformInfoObjectConfig.jvm_getParentTransforms_0 <- function(this) {
        return(JR.send(this, "jm_getTransforms_1", JR.get(TransformInfoData.jm_getInstance_0(), "PARENT")))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getParentTransforms_0", TransformInfoObjectConfig.jvm_getParentTransforms_0)

TransformInfoObjectConfig.jvm_getRootNode_0 <- function(this) {
        return(JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getRootNode_0", TransformInfoObjectConfig.jvm_getRootNode_0)

TransformInfoObjectConfig.jvm_setOutputTypeName_1 <- function(this, outputTypeName) {
        this$outputTypeName <- outputTypeName
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_setOutputTypeName_1", TransformInfoObjectConfig.jvm_setOutputTypeName_1)

TransformInfoObjectConfig.jvm_getOutputTypeName_0 <- function(this) {
        return(this$outputTypeName)
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getOutputTypeName_0", TransformInfoObjectConfig.jvm_getOutputTypeName_0)

TransformInfoObjectConfig.jvm_getInputOutputTypeName_0 <- function(this) {
        node <- DomSearchHelper.jm_getNode_2(JR.get(InputOutputTypeData.jm_getInstance_0(), "NAME"), JR.send(JR.send(this, "jm_getRootNode_0"), "jm_getChildNodes_0"))
        return(DomNodeHelper.jm_getTextNodeValue_1(node))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getInputOutputTypeName_0", TransformInfoObjectConfig.jvm_getInputOutputTypeName_0)

TransformInfoObjectConfig.jvm_getInputOutputTypeFile_0 <- function(this) {
        node <- DomSearchHelper.jm_getNode_2(JR.get(InputOutputTypeData.jm_getInstance_0(), "FILE"), JR.send(JR.send(this, "jm_getRootNode_0"), "jm_getChildNodes_0"))
        return(DomNodeHelper.jm_getTextNodeValue_1(node))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getInputOutputTypeFile_0", TransformInfoObjectConfig.jvm_getInputOutputTypeFile_0)

TransformInfoObjectConfig.jvm_getImportUriPath_0 <- function(this) {
        node <- DomSearchHelper.jm_getNode_2(JR.get(XslData.jm_getInstance_0(), "ROOT_IMPORT_URI"), JR.send(JR.send(this, "jm_getRootNode_0"), "jm_getChildNodes_0"))
        return(DomNodeHelper.jm_getTextNodeValue_1(node))
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_getImportUriPath_0", TransformInfoObjectConfig.jvm_getImportUriPath_0)

TransformInfoObjectConfig.jvm_toString_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(this$document)) {
                return(XmlDocumentHelper.jm_toString_1(this$document))
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", "DOM Document error", this, JR.get(this$commonStrings, "TOSTRING"))
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoObjectConfig.jclass, "jm_toString_0", TransformInfoObjectConfig.jvm_toString_0)



