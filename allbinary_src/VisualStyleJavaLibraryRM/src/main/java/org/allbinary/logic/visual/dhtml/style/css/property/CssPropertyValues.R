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
# package org.allbinary.logic.visual.dhtml.style.css.property

CssPropertyValues.jclass <- JR.newClass("CssPropertyValues", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, propertyValueVector = NULL), FALSE)
CssPropertyValues.jclinitDone <- FALSE
CssPropertyValues.jclinit <- function() {
    if (!CssPropertyValues.jclinitDone) {
        CssPropertyValues.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssPropertyValues.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CssPropertyValues.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssPropertyValues.jfields(this)
        this$propertyValueVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
CssPropertyValues.jnew_0 <- function() { this <- JR.newObject(CssPropertyValues.jclass); CssPropertyValues.jinit_0(this); this }

CssPropertyValues.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    CssPropertyValues.jfields(this)
        indexPropertyValueHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        this$propertyValueVector <- BasicArrayListD.jnew_0()
        cssPropertyNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(CssPropertyValueData.jm_getInstance_0(), "NAME"), JR.send(node, "jm_getChildNodes_0"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STYLE"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Properties: ", JR.str(JR.send(cssPropertyNodeVector, "jm_size_0"))), this, "CssProperties()")
        }
        size <- JR.send(cssPropertyNodeVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            cssPropertyValueNode <- JR.send(cssPropertyNodeVector, "jm_get_1", index)
            valueNode <- DomSearchHelper.jm_getNode_2(DomData.jstatic_VALUE(), JR.send(cssPropertyValueNode, "jm_getChildNodes_0"))
            propertyValue <- DomNodeHelper.jm_getTextNodeValue_1(valueNode)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STYLE"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Property Value: ", JR.str(propertyValue)), this, "CssProperties()")
            }
            indexNode <- DomSearchHelper.jm_getNode_2(DomData.jstatic_INDEX(), JR.send(cssPropertyValueNode, "jm_getChildNodes_0"))
            indexValue <- DomNodeHelper.jm_getTextNodeValue_1(indexNode)
            JR.send(indexPropertyValueHashMap, "jm_put_2", indexValue, propertyValue)
                index <- JR.i32(index + 1)
            }
        }
        size2 <- JR.send(JR.send(indexPropertyValueHashMap, "jm_keySet_0"), "jm_size_0")
        {
            index <- 0
            while (index < size2) {
            indexInt <- index
            propertyValue <- JR.send(indexPropertyValueHashMap, "jm_get_1", JR.toString(indexInt))
            JR.send(this$propertyValueVector, "jm_add_1", propertyValue)
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
CssPropertyValues.jnew_1 <- function(jp1) { this <- JR.newObject(CssPropertyValues.jclass); CssPropertyValues.jinit_1(this, jp1); this }

CssPropertyValues.jvm_toHashMap_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        cssPropertyValueData <- CssPropertyValueData.jm_getInstance_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        stringBuffer <- StringMaker.jnew_0()
        size <- JR.send(this$propertyValueVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            value <- JR.send(this$propertyValueVector, "jm_get_1", index)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(cssPropertyValueData, "NAME"))
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN"))
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE"))
            JR.send(hashMap, "jm_put_2", JR.toString(stringBuffer), value)
            index <- JR.i32(index + 1)
                index <- JR.i32(index + 1)
            }
        }
        return(hashMap)
}
JR.defineMethod(CssPropertyValues.jclass, "jm_toHashMap_0", CssPropertyValues.jvm_toHashMap_0)

CssPropertyValues.jvm_toXmlNode_1 <- function(this, document) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            hashMap <- JR.send(this, "jm_toHashMap_0")
            JR.send(this$logUtil, "jm_putF_3", JR.concat("CssPropertyValues HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()")
        }
        return(ModDomHelper.jm_createNameValueIndexNodes_4(document, JR.get(CssPropertyData.jm_getInstance_0(), "VALUES"), JR.get(CssPropertyValueData.jm_getInstance_0(), "NAME"), this$propertyValueVector))
}
JR.defineMethod(CssPropertyValues.jclass, "jm_toXmlNode_1", CssPropertyValues.jvm_toXmlNode_1)



