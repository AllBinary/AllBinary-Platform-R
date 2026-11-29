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
# package org.allbinary.logic.communication.http.request

#containing string values and other hashmaps of the like
NameSpaceRequestParams.jclass <- JR.newClass("NameSpaceRequestParams", function() RequestParams.jclass, function() list(),
    list(logUtil = NULL), FALSE)
NameSpaceRequestParams.jclinitDone <- FALSE
NameSpaceRequestParams.jclinit <- function() {
    if (!NameSpaceRequestParams.jclinitDone) {
        NameSpaceRequestParams.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NameSpaceRequestParams.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NameSpaceRequestParams.jinit_0 <- function(this) {
        RequestParams.jinit_0(this)
        NameSpaceRequestParams.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", "Constructing empty", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
NameSpaceRequestParams.jnew_0 <- function() { this <- JR.newObject(NameSpaceRequestParams.jclass); NameSpaceRequestParams.jinit_0(this); this }

NameSpaceRequestParams.jinit_1 <- function(this, jp1) {
    invisible(this)
}
NameSpaceRequestParams.jnew_1 <- function(jp1) { this <- JR.newObject(NameSpaceRequestParams.jclass); NameSpaceRequestParams.jinit_1(this, jp1); this }

NameSpaceRequestParams.jvm_createPackageNode_3 <- function(this, document, packageName, packagePropertiesHashMap) {
        node <- JR.send(document, "jm_createElement_1", packageName)
        propertyKeySet <- JR.send(packagePropertiesHashMap, "jm_keySet_0")
        propertyKeySetArray <- JR.send(propertyKeySet, "jm_toArray_0")
        size <- JR.alength(propertyKeySetArray)
        {
            index <- 0
            while (index < size) {
            propertyName <- JR.aget(propertyKeySetArray, index)
            propertyValue <- JR.send(packagePropertiesHashMap, "jm_get_1", propertyName)
            propertyNode <- ModDomHelper.jm_createTextNode_3(document, propertyName, propertyValue)
            JR.send(node, "jm_appendChild_1", propertyNode)
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_createPackageNode_3", NameSpaceRequestParams.jvm_createPackageNode_3)

NameSpaceRequestParams.jvm_createPackageMultiNode_4 <- function(this, document, nameSpaceRequestParam, packageName, packagePropertiesHashMap) {
        beginIndex <- JR.indexOf(packageName, utf8ToInt("["))
        indexValue <- JR.substring(packageName, JR.i32(beginIndex + 1), JR.i32(JR.length(packageName) - 1))
        multiElementPackage <- JR.substring(packageName, 0, beginIndex)
        selectedValue <- JR.send(nameSpaceRequestParam, "jm_getValue_0")
        propertyValue <- JR.send(packagePropertiesHashMap, "jm_get_1", DomData.jstatic_VALUE())
        if (JR.compareTo(propertyValue, NameSpaceRequestParamData.jstatic_VALUE()) != 0) {
            selectedValue <- propertyValue
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nAppending Multinode Element: ", JR.str(multiElementPackage))), "[")), JR.str(indexValue))), "] ")), JR.str(selectedValue)), this, "createPackageMultiNode")
        }
        nextNode <- ModDomHelper.jm_createNameValueNodes_3(document, multiElementPackage, selectedValue)
        indexNode <- ModDomHelper.jm_createTextNode_3(document, DomData.jstatic_INDEX(), indexValue)
        JR.send(nextNode, "jm_appendChild_1", indexNode)
        return(nextNode)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_createPackageMultiNode_4", NameSpaceRequestParams.jvm_createPackageMultiNode_4)

NameSpaceRequestParams.jvm_getRootNode_3 <- function(this, rootElementPackage, packagePropertiesHashMap, document) {
        rootNode <- DomSearchHelper.jm_getNodeNoThrow_2(rootElementPackage, JR.send(document, "jm_getChildNodes_0"))
        if (is.null(rootNode)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nAppending Document Root: ", "\nElementName: ")), JR.str(rootElementPackage))), "\nProperties: ")), JR.str(JR.toString(packagePropertiesHashMap))), this, "getRootNode")
            }
            node <- JR.send(this, "jm_createPackageNode_3", document, rootElementPackage, packagePropertiesHashMap)
            JR.send(document, "jm_appendChild_1", node)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("\nAppended Document Created: ", JR.str(XmlDocumentHelper.jm_toString_1(document))), this, "getRootNode")
            }
            return(node)
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", "\nUsing Existing Root Node", this, "getRootNode")
            }
            return(rootNode)
        }
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_getRootNode_3", NameSpaceRequestParams.jvm_getRootNode_3)

NameSpaceRequestParams.jvm_addNewProperties_3 <- function(this, document, node, nextPackagePropertiesHashMap) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "\nAdding Any New Properties: "), "jm_append_1", JR.toString(nextPackagePropertiesHashMap)), "jm_append_1", "\nto node: "), "jm_append_1", JR.send(node, "jm_getNodeName_0"))), this, "addNewProperties")
        }
        propertyNameSet <- JR.send(nextPackagePropertiesHashMap, "jm_keySet_0")
        propertyNameSetArray <- JR.send(propertyNameSet, "jm_toArray_0")
        size <- JR.alength(propertyNameSetArray)
        {
            index <- 0
            while (index < size) {
            nextPropertyName <- JR.aget(propertyNameSetArray, index)
            propertyValue <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", JR.send(nextPackagePropertiesHashMap, "jm_get_1", nextPropertyName))
            valueNode <- DomSearchHelper.jm_getNodeNoThrow_2(nextPropertyName, JR.send(node, "jm_getChildNodes_0"))
            if (!is.null(valueNode)) {
                existingElementNodeTextNodeValue <- DomNodeHelper.jm_getTextNodeValue_1(valueNode)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nIf property: \"", JR.str(nextPropertyName))), " is the same as:\n")), "Node: ")), JR.str(JR.send(node, "jm_getNodeName_0")))), " then: ")), JR.str(propertyValue))), "==")), JR.str(existingElementNodeTextNodeValue)), this, "addNewProperties")
                }
                if (JR.compareTo(propertyValue, existingElementNodeTextNodeValue) != 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                        JR.send(this$logUtil, "jm_putF_3", "At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties")
                    }
                    JR.throw(Exception.jnew_1("Property Modifications Should Not Occur"))
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Adding a new Property: ", JR.str(nextPropertyName))), "=")), JR.str(propertyValue)), this, "addNewProperties")
                }
                newPropertyNode <- ModDomHelper.jm_createTextNode_3(document, nextPropertyName, propertyValue)
                JR.send(node, "jm_appendChild_1", newPropertyNode)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_addNewProperties_3", NameSpaceRequestParams.jvm_addNewProperties_3)

NameSpaceRequestParams.jvm_isElementValueTextNodeEqual_2 <- function(this, nextPackagePropertiesHashMap, node) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nComparing the value property in: ", JR.str(JR.toString(nextPackagePropertiesHashMap)))), "\nto node child leaves of node: ")), JR.str(JR.send(node, "jm_getNodeName_0"))), this, "isElementValueTextNodeEqual")
        }
        propertyValue <- JR.send(nextPackagePropertiesHashMap, "jm_get_1", DomData.jstatic_VALUE())
        valueNode <- DomSearchHelper.jm_getNodeNoThrow_2(DomData.jstatic_VALUE(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(valueNode)) {
            existingElementNodeTextNodeValue <- DomNodeHelper.jm_getTextNodeValue_1(valueNode)
            if (JR.compareTo(propertyValue, existingElementNodeTextNodeValue) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Value Node is the same", this, "isElementValueTextNodeEqual")
                }
                return(TRUE)
            }
        } else {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_isElementValueTextNodeEqual_2", NameSpaceRequestParams.jvm_isElementValueTextNodeEqual_2)

NameSpaceRequestParams.jvm_isElementValueTextNodeUnique_2 <- function(this, nextPackagePropertiesHashMap, elementNodeVector) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("\nComparing Properties of: ", JR.str(JR.send(elementNodeVector, "jm_size_0")))), " Nodes"), this, "isElementValueTextNodeUnique")
        }
        size <- JR.send(elementNodeVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            existingElementNode <- JR.send(elementNodeVector, "jm_get_1", index)
            if (JR.send(this, "jm_isElementValueTextNodeEqual_2", nextPackagePropertiesHashMap, existingElementNode)) {
                return(index)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_isElementValueTextNodeUnique_2", NameSpaceRequestParams.jvm_isElementValueTextNodeUnique_2)

NameSpaceRequestParams.jvm_addChildren_3 <- function(this, document, rootNode, nameSpaceRequestParam) {
        node <- rootNode
        packageVector <- JR.send(nameSpaceRequestParam, "jm_getPackages_0")
        size <- JR.send(packageVector, "jm_size_0")
        {
            index <- 1
            while (index < size) {
            nextPackageName <- JR.send(packageVector, "jm_get_1", index)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "\nTrying to Add Child to Node: "), "jm_append_1", JR.send(node, "jm_getNodeName_0")), "jm_append_1", "\nwith new PackageName: "), "jm_append_1", nextPackageName)), this, "addChildren")
            }
            nextPackagePropertiesHashMap <- JR.send(nameSpaceRequestParam, "jm_getPackageProperties_1", index)
            elementNodeVector <- DomSearchHelper.jm_getAllNodesNoThrow_2(nextPackageName, JR.send(node, "jm_getChildNodes_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("\nDocument Contains ", JR.str(JR.send(elementNodeVector, "jm_size_0")))), " Node(s) With Same Name"), this, "addChildren")
            }
            isElementValueTextNodeUniqueIndex <- JR.send(this, "jm_isElementValueTextNodeUnique_2", nextPackagePropertiesHashMap, elementNodeVector)
            if ((JR.send(elementNodeVector, "jm_size_0") == 0 || isElementValueTextNodeUniqueIndex == JR.i32(-1)) && !JR.endsWith(nextPackageName, JR.get(CommonSeps.jm_getInstance_0(), "BRACKET_CLOSE"))) {
                nextNode <- JR.send(this, "jm_createPackageNode_3", document, nextPackageName, nextPackagePropertiesHashMap)
                JR.send(node, "jm_appendChild_1", nextNode)
                node <- nextNode
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("\nAppended Package: ", JR.str(JR.send(node, "jm_getNodeName_0"))), this, "addChildren")
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("\nAppended Document Created: ", JR.str(XmlDocumentHelper.jm_toString_1(document))), this, "addChildren")
                }
            } else if (JR.endsWith(nextPackageName, JR.get(CommonSeps.jm_getInstance_0(), "BRACKET_CLOSE"))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Package is MultiNode: just append", this, "addChildren")
                }
                nextNode <- JR.send(this, "jm_createPackageMultiNode_4", document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap)
                JR.send(node, "jm_appendChild_1", nextNode)
                node <- nextNode
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("\nAppended Multinode Element: ", JR.str(XmlDocumentHelper.jm_toString_1(document))), this, "addChildren")
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren")
                }
                nodeNameDuplicateNode <- JR.send(elementNodeVector, "jm_get_1", isElementValueTextNodeUniqueIndex)
                node <- JR.send(this, "jm_addNewProperties_3", document, nodeNameDuplicateNode, nextPackagePropertiesHashMap)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", "\nDuplicate Node Found: Moving to next child ^", this, "addChildre")
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(document)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_addChildren_3", NameSpaceRequestParams.jvm_addChildren_3)

NameSpaceRequestParams.jvm_addNameSpace_3 <- function(this, key, value, document) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "NameSpace key: "), "jm_append_1", key), "jm_append_1", " Value: "), "jm_append_1", value)), this, "addNameSpace")
        }
        nameSpaceRequestParam <- NameSpaceRequestParam.jnew_2(key, value)
        packageVector <- JR.send(nameSpaceRequestParam, "jm_getPackages_0")
        size <- JR.send(packageVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            packageName <- JR.send(packageVector, "jm_get_1", index)
            packagePropertiesHashMap <- JR.send(nameSpaceRequestParam, "jm_getPackageProperties_1", JR.send(packageVector, "jm_indexOf_1", packageName))
            rootNode <- JR.send(this, "jm_getRootNode_3", packageName, packagePropertiesHashMap, document)
            if (index < JR.i32(size - 1)) {
                return(JR.send(this, "jm_addChildren_3", document, rootNode, nameSpaceRequestParam))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(document)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_addNameSpace_3", NameSpaceRequestParams.jvm_addNameSpace_3)

NameSpaceRequestParams.jvm_toHashMap_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        keys <- JR.send(JR.send(this, "jm_getMap_0"), "jm_keySet_0")
        keyArray <- JR.send(keys, "jm_toArray_0")
        keySize <- JR.alength(keyArray)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("NameSpace Request Size: ", JR.str(JR.send(keys, "jm_size_0"))), this, "toHashMap")
        }
        {
            i <- 0
            while (i < keySize) {
            key <- JR.aget(keyArray, i)
            anyType <- JR.send(JR.send(this, "jm_getMap_0"), "jm_get_1", key)
            className <- JR.className(anyType)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Request Param Class: ", JR.str(className)), this, "toHashMap")
            }
            if (is.character(JR.send(JR.send(this, "jm_getMap_0"), "jm_get_1", key))) {
                value <- JR.send(JR.send(this, "jm_getMap_0"), "jm_get_1", key)
                if (JR.indexOf(key, NameSpaceRequestParamData.jstatic_NAME()) < 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Not NameSpace key: ", JR.str(key))), " Value: ")), JR.str(value)), this, "toHashMap()")
                    }
                    JR.send(hashMap, "jm_put_2", JR.newString(key), JR.newString(value))
                } else {
                    document <- JR.send(this, "jm_addNameSpace_3", JR.newString(key), JR.newString(value), document)
                }
            } else if (JR.instanceOf(JR.send(JR.send(this, "jm_getMap_0"), "jm_get_1", key), .jclass)) {
                values <- JR.send(JR.send(this, "jm_getMap_0"), "jm_get_1", key)
                if (JR.indexOf(key, NameSpaceRequestParamData.jstatic_NAME()) < 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Not NameSpace key: ", JR.str(key))), " Value: ")), JR.str(JR.aget(values, 0))), this, "toHashMap()")
                    }
                    JR.send(hashMap, "jm_put_2", JR.newString(key), JR.newString(JR.aget(values, 0)))
                } else {
                    document <- JR.send(this, "jm_addNameSpace_3", JR.newString(key), JR.newString(JR.aget(values, 0)), document)
                }
            }
                i <- JR.i32(i + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("NameSpaceRequestParams: ", JR.str(JR.toString(JR.send(this, "jm_getMap_0"))))), "\ntoHashMap(): ")), JR.str(JR.toString(hashMap)))), "\nDocument Created: ")), JR.str(XmlDocumentHelper.jm_toString_1(document))), this, "toHashMap()")
        }
        JR.send(hashMap, "jm_put_2", NameSpaceRequestParamData.jstatic_DOCUMENT(), document)
        return(hashMap)
}
JR.defineMethod(NameSpaceRequestParams.jclass, "jm_toHashMap_0", NameSpaceRequestParams.jvm_toHashMap_0)



