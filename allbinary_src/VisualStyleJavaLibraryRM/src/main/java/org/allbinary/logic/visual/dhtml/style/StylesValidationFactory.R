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
# package org.allbinary.logic.visual.dhtml.style

StylesValidationFactory.jclass <- JR.newClass("StylesValidationFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StylesValidationFactory.jcell_instance <- NULL
StylesValidationFactory.jclinitDone <- FALSE
StylesValidationFactory.jclinit <- function() {
    if (!StylesValidationFactory.jclinitDone) {
        StylesValidationFactory.jclinitDone <<- TRUE
        StylesValidationFactory.jcell_instance <<- StylesValidationFactory.jnew_0()
    }
    invisible(NULL)
}
StylesValidationFactory.jstatic_instance <- function() { StylesValidationFactory.jclinit(); StylesValidationFactory.jcell_instance }
StylesValidationFactory.jsetstatic_instance <- function(jvalue) { StylesValidationFactory.jclinit(); StylesValidationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StylesValidationFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StylesValidationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StylesValidationFactory.jfields(this)
    invisible(this)
}
StylesValidationFactory.jnew_0 <- function() { this <- JR.newObject(StylesValidationFactory.jclass); StylesValidationFactory.jinit_0(this); this }

StylesValidationFactory.jm_getInstance_0 <- function() {
        return(StylesValidationFactory.jstatic_instance())
}

StylesValidationFactory.jvm_getInstance_1 <- function(this, document) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        nodeList <- JR.send(document, "jm_getElementsByTagName_1", JR.get(StylesData.jm_getInstance_0(), "NAME"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Style Present: ", JR.str(XmlDocumentHelper.jm_toString_1(document))), this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Styles Present: ", JR.str(JR.send(nodeList, "jm_getLength_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            stylesNode <- JR.send(nodeList, "jm_item_1", index)
            styleNodeList <- DomSearchHelper.jm_getAllNodes_2(JR.get(StyleData.jm_getInstance_0(), "NAME"), JR.send(stylesNode, "jm_getChildNodes_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Style Nodes Present: ", JR.str(JR.send(styleNodeList, "jm_size_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
            }
            {
                styleNodesIndex <- 0
                while (styleNodesIndex < JR.send(styleNodeList, "jm_size_0")) {
                styleNode <- JR.send(styleNodeList, "jm_get_1", styleNodesIndex)
                cssElementStyleNodeList <- DomSearchHelper.jm_getAllNodes_2(JR.get(CssElementData.jm_getInstance_0(), "NAME"), JR.send(styleNode, "jm_getChildNodes_0"))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Element Nodes Present: ", JR.str(JR.send(cssElementStyleNodeList, "jm_size_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
                }
                return(CssElementsValidationFactory.jm_getInstance_1(cssElementStyleNodeList))
                    styleNodesIndex <- JR.i32(styleNodesIndex + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", "No Style Present", this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        return(BasicArrayListD.jnew_0())
}
JR.defineMethod(StylesValidationFactory.jclass, "jm_getInstance_1", StylesValidationFactory.jvm_getInstance_1)

StylesValidationFactory.jm_getInstance_1 <- function(hashMap) {
        stylesDocument <- JR.send(hashMap, "jm_get_1", NameSpaceRequestParamData.jstatic_DOCUMENT())
        return(JR.send(StylesValidationFactory.jm_getInstance_0(), "jm_getInstance_1", stylesDocument))
}



