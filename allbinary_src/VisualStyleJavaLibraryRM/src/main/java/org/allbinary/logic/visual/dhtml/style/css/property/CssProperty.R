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

CssProperty.jclass <- JR.newClass("CssProperty", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, propertyName = NULL, cssPropertyValues = NULL), FALSE)
CssProperty.jclinitDone <- FALSE
CssProperty.jclinit <- function() {
    if (!CssProperty.jclinitDone) {
        CssProperty.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssProperty.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CssProperty.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CssProperty.jnew_1 <- function(jp1) { this <- JR.newObject(CssProperty.jclass); CssProperty.jinit_1(this, jp1); this }

CssProperty.jvm_getName_0 <- function(this) {
        return(this$propertyName)
}
JR.defineMethod(CssProperty.jclass, "jm_getName_0", CssProperty.jvm_getName_0)

CssProperty.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(CssPropertyData.jm_getInstance_0(), "NAME"), this$propertyName)
        return(hashMap)
}
JR.defineMethod(CssProperty.jclass, "jm_toHashMap_0", CssProperty.jvm_toHashMap_0)

CssProperty.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("CssView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()")
        }
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(CssPropertyData.jm_getInstance_0(), "NAME"), this$propertyName)
        JR.send(node, "jm_appendChild_1", JR.send(this$cssPropertyValues, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(CssProperty.jclass, "jm_toXmlNode_1", CssProperty.jvm_toXmlNode_1)



