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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

CssStyleValidation.jclass <- JR.newClass("CssStyleValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, cssStyleElementVector = NULL), FALSE)
CssStyleValidation.jclinitDone <- FALSE
CssStyleValidation.jclinit <- function() {
    if (!CssStyleValidation.jclinitDone) {
        CssStyleValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssStyleValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CssStyleValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    CssStyleValidation.jfields(this)
        this$cssStyleElementVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
CssStyleValidation.jnew_0 <- function() { this <- JR.newObject(CssStyleValidation.jclass); CssStyleValidation.jinit_0(this); this }

CssStyleValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CssStyleValidation.jnew_1 <- function(jp1) { this <- JR.newObject(CssStyleValidation.jclass); CssStyleValidation.jinit_1(this, jp1); this }

CssStyleValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            size <- JR.send(this$cssStyleElementVector, "jm_size_0")
            {
                i <- 0
                while (i < size) {
                styleValidationInterface <- JR.send(this$cssStyleElementVector, "jm_get_1", i)
                if (!JR.send(JR.send(styleValidationInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
                    isValid <- FALSE
                }
                    i <- JR.i32(i + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("End: ", JR.str(isValid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(isValid)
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
JR.defineMethod(CssStyleValidation.jclass, "jm_isValid_0", CssStyleValidation.jvm_isValid_0)

CssStyleValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CssStyleValidation.jclass, "jm_validationInfo_0", CssStyleValidation.jvm_validationInfo_0)

CssStyleValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CssStyleValidation.jclass, "jm_toValidationInfoDoc_0", CssStyleValidation.jvm_toValidationInfoDoc_0)

CssStyleValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(CssStyleValidation.jclass, "jm_toValidationInfoNode_1", CssStyleValidation.jvm_toValidationInfoNode_1)

CssStyleValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(StylesData.jm_getInstance_0(), "NAME"))
        styleNode <- JR.send(document, "jm_createElement_1", JR.get(StyleData.jm_getInstance_0(), "NAME"))
        JR.send(node, "jm_appendChild_1", styleNode)
        size <- JR.send(this$cssStyleElementVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            styleDomNodeInterface <- JR.send(this$cssStyleElementVector, "jm_get_1", i)
            JR.send(styleNode, "jm_appendChild_1", JR.send(styleDomNodeInterface, "jm_toXmlNode_1", document))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(CssStyleValidation.jclass, "jm_toXmlNode_1", CssStyleValidation.jvm_toXmlNode_1)



