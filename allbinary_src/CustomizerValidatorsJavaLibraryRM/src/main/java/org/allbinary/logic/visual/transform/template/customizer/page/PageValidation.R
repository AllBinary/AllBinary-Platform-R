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
# package org.allbinary.logic.visual.transform.template.customizer.page

PageValidation.jclass <- JR.newClass("PageValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, title = NULL), FALSE)
PageValidation.jclinitDone <- FALSE
PageValidation.jclinit <- function() {
    if (!PageValidation.jclinitDone) {
        PageValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PageValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PageValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    PageValidation.jfields(this)
        this$title <- TitleValidation.jnew_0()
    invisible(this)
}
PageValidation.jnew_0 <- function() { this <- JR.newObject(PageValidation.jclass); PageValidation.jinit_0(this); this }

PageValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
PageValidation.jnew_1 <- function(jp1) { this <- JR.newObject(PageValidation.jclass); PageValidation.jinit_1(this, jp1); this }

PageValidation.jvm_getFormData_1 <- function(this, hashMap) {
        this$title <- TitleValidation.jnew_1(hashMap)
}
JR.defineMethod(PageValidation.jclass, "jm_getFormData_1", PageValidation.jvm_getFormData_1)

PageValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "PageValidation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (!JR.send(JR.send(this$title, "jm_isValid_0"), "jm_booleanValue_0")) {
                valid <- FALSE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("PageValidation: ", JR.str(valid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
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
JR.defineMethod(PageValidation.jclass, "jm_isValid_0", PageValidation.jvm_isValid_0)

PageValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (!JR.send(JR.send(this$title, "jm_isValid_0"), "jm_booleanValue_0")) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$title, "jm_validationInfo_0"))
            }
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
JR.defineMethod(PageValidation.jclass, "jm_validationInfo_0", PageValidation.jvm_validationInfo_0)

PageValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PageValidation.jclass, "jm_toValidationInfoDoc_0", PageValidation.jvm_toValidationInfoDoc_0)

PageValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(PageValidation.jclass, "jm_toValidationInfoNode_1", PageValidation.jvm_toValidationInfoNode_1)

PageValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(PageData.jm_getInstance_0(), "NAME"))
        JR.send(node, "jm_appendChild_1", JR.send(this$title, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(PageValidation.jclass, "jm_toXmlNode_1", PageValidation.jvm_toXmlNode_1)



