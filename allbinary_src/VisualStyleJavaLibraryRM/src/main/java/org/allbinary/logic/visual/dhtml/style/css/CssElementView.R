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
# package org.allbinary.logic.visual.dhtml.style.css

CssElementView.jclass <- JR.newClass("CssElementView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, TITLE = NULL, DESCRIPTION = NULL, value = NULL, title = NULL, description = NULL, cssElementVector = NULL, cssPropertyVector = NULL), FALSE)
CssElementView.jclinitDone <- FALSE
CssElementView.jclinit <- function() {
    if (!CssElementView.jclinitDone) {
        CssElementView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssElementView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$TITLE <- "title"
    this$DESCRIPTION <- "description"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CssElementView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssElementView.jfields(this)
        this$cssPropertyVector <- BasicArrayListD.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        this$title <- JR.get(stringUtil, "EMPTY_STRING")
        this$description <- JR.get(stringUtil, "EMPTY_STRING")
        this$value <- JR.get(stringUtil, "EMPTY_STRING")
    invisible(this)
}
CssElementView.jnew_0 <- function() { this <- JR.newObject(CssElementView.jclass); CssElementView.jinit_0(this); this }

CssElementView.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    CssElementView.jfields(this)
        jcaught1 <- tryCatch({
            valueNode <- DomSearchHelper.jm_getNode_2(DomData.jstatic_VALUE(), JR.send(node, "jm_getChildNodes_0"))
            this$value <- DomNodeHelper.jm_getTextNodeValue_1(valueNode)
            titleValueNode <- DomSearchHelper.jm_getNodeNoThrow_2(this$TITLE, JR.send(node, "jm_getChildNodes_0"))
            if (!is.null(titleValueNode)) {
                this$title <- DomNodeHelper.jm_getTextNodeValue_1(titleValueNode)
            } else {
                stringUtil <- StringUtil.jm_getInstance_0()
                this$title <- JR.get(stringUtil, "EMPTY_STRING")
            }
            descriptionValueNode <- DomSearchHelper.jm_getNodeNoThrow_2(this$DESCRIPTION, JR.send(node, "jm_getChildNodes_0"))
            if (!is.null(descriptionValueNode)) {
                this$description <- DomNodeHelper.jm_getTextNodeValue_1(descriptionValueNode)
            } else {
                this$description <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Value: "), "jm_append_1", this$value), "jm_append_1", "\nTitle: "), "jm_append_1", this$title), "jm_append_1", "\nDescription: "), "jm_append_1", this$description)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            }
            cssElementStyleNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(CssElementData.jm_getInstance_0(), "NAME"), JR.send(node, "jm_getChildNodes_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Child Css Elements: ", JR.str(JR.send(cssElementStyleNodeVector, "jm_size_0"))), this, "CssElementView()")
            }
            this$cssElementVector <- CssElementsValidationFactory.jm_getInstance_1(cssElementStyleNodeVector)
            nodeList <- JR.send(node, "jm_getChildNodes_0")
            this$cssPropertyVector <- CssPropertiesValidationFactory.jm_getInstance_1(nodeList)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Value: "), "jm_append_1", this$value), "jm_append_1", "\nTitle: "), "jm_append_1", this$title), "jm_append_1", "\nDescription: "), "jm_append_1", this$description)), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(Exception.jnew_1("CssElementView"))
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CssElementView.jnew_1 <- function(jp1) { this <- JR.newObject(CssElementView.jclass); CssElementView.jinit_1(this, jp1); this }

CssElementView.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(CssElementView.jclass, "jm_getValue_0", CssElementView.jvm_getValue_0)

CssElementView.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", DomData.jstatic_VALUE(), this$value)
        JR.send(hashMap, "jm_put_2", this$TITLE, this$title)
        JR.send(hashMap, "jm_put_2", this$DESCRIPTION, this$description)
        return(hashMap)
}
JR.defineMethod(CssElementView.jclass, "jm_toHashMap_0", CssElementView.jvm_toHashMap_0)

CssElementView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("CssView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode")
        }
        node <- ModDomHelper.jm_createNodeWithValueNodes_3(document, JR.get(CssElementData.jm_getInstance_0(), "NAME"), hashMap)
        size <- JR.send(this$cssPropertyVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            cssPropertyDomNodeInterface <- JR.send(this$cssPropertyVector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(cssPropertyDomNodeInterface, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        size2 <- JR.send(this$cssElementVector, "jm_size_0")
        {
            index <- 0
            while (index < size2) {
            cssElementDomNodeInterface <- JR.send(this$cssElementVector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(cssElementDomNodeInterface, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(CssElementView.jclass, "jm_toXmlNode_1", CssElementView.jvm_toXmlNode_1)



