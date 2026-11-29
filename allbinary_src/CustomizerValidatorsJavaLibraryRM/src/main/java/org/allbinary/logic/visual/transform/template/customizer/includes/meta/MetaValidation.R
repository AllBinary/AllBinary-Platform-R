#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# III
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

MetaValidation.jclass <- JR.newClass("MetaValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, label = NULL, name = NULL, httpEquiv = NULL, content = NULL), FALSE)
MetaValidation.jclinitDone <- FALSE
MetaValidation.jclinit <- function() {
    if (!MetaValidation.jclinitDone) {
        MetaValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MetaValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MetaValidation.jinit_4 <- function(this, htmlMetaAttributeData, label, attributeValue, contentValue) {
    Validation.jinit_0(this)
    MetaValidation.jfields(this)
        this$label <- label
        if (JR.equals(htmlMetaAttributeData, JR.get(HtmlMetaAttributeDataFactory.jm_getInstance_0(), "HTTP_EQUIV"))) {
            this$httpEquiv <- attributeValue
        } else if (JR.equals(htmlMetaAttributeData, JR.get(HtmlMetaAttributeDataFactory.jm_getInstance_0(), "NAME"))) {
            this$name <- attributeValue
        }
        this$content <- contentValue
    invisible(this)
}
MetaValidation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(MetaValidation.jclass); MetaValidation.jinit_4(this, jp1, jp2, jp3, jp4); this }

MetaValidation.jinit_1 <- function(this, document) {
    Validation.jinit_0(this)
    MetaValidation.jfields(this)
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
    invisible(this)
}
MetaValidation.jnew_1 <- function(jp1) { this <- JR.newObject(MetaValidation.jclass); MetaValidation.jinit_1(this, jp1); this }

MetaValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MetaValidation.jclass, "jm_isValid_0", MetaValidation.jvm_isValid_0)

MetaValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MetaValidation.jclass, "jm_validationInfo_0", MetaValidation.jvm_validationInfo_0)

MetaValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(MetaValidation.jclass, "jm_toValidationInfoDoc_0", MetaValidation.jvm_toValidationInfoDoc_0)

MetaValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(MetaValidation.jclass, "jm_toValidationInfoNode_1", MetaValidation.jvm_toValidationInfoNode_1)

MetaValidation.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        htmlMetaAttributeDataFactory <- HtmlMetaAttributeDataFactory.jm_getInstance_0()
        JR.send(hashMap, "jm_put_2", JR.toString(JR.get(HtmlMetaData.jm_getInstance_0(), "LABEL")), this$label)
        JR.send(hashMap, "jm_put_2", JR.toString(JR.get(htmlMetaAttributeDataFactory, "NAME")), this$name)
        JR.send(hashMap, "jm_put_2", JR.toString(JR.get(htmlMetaAttributeDataFactory, "HTTP_EQUIV")), this$httpEquiv)
        JR.send(hashMap, "jm_put_2", JR.toString(JR.get(htmlMetaAttributeDataFactory, "CONTENT")), this$content)
        return(hashMap)
}
JR.defineMethod(MetaValidation.jclass, "jm_toHashMap_0", MetaValidation.jvm_toHashMap_0)

MetaValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.toString(JR.get(HtmlMetaData.jm_getInstance_0(), "NAME")), JR.send(this, "jm_toHashMap_0"))
        return(node)
}
JR.defineMethod(MetaValidation.jclass, "jm_toXmlNode_1", MetaValidation.jvm_toXmlNode_1)



