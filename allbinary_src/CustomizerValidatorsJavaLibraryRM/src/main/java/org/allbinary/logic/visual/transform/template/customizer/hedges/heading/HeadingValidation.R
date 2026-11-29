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
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

HeadingValidation.jclass <- JR.newClass("HeadingValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, title = NULL, logo = NULL), FALSE)
HeadingValidation.jclinitDone <- FALSE
HeadingValidation.jclinit <- function() {
    if (!HeadingValidation.jclinitDone) {
        HeadingValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HeadingValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HeadingValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    HeadingValidation.jfields(this)
        this$title <- TitleValidation.jnew_0()
        this$logo <- LogoValidation.jnew_0()
    invisible(this)
}
HeadingValidation.jnew_0 <- function() { this <- JR.newObject(HeadingValidation.jclass); HeadingValidation.jinit_0(this); this }

HeadingValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
HeadingValidation.jnew_1 <- function(jp1) { this <- JR.newObject(HeadingValidation.jclass); HeadingValidation.jinit_1(this, jp1); this }

HeadingValidation.jvm_getFormData_1 <- function(this, hashMap) {
        this$title <- TitleValidation.jnew_1(hashMap)
        this$logo <- LogoValidation.jnew_1(hashMap)
}
JR.defineMethod(HeadingValidation.jclass, "jm_getFormData_1", HeadingValidation.jvm_getFormData_1)

HeadingValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            titleValid <- TRUE
            logoValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (!JR.send(JR.send(this$title, "jm_isValid_0"), "jm_booleanValue_0")) {
                titleValid <- FALSE
            }
            if (!JR.send(JR.send(this$logo, "jm_isValid_0"), "jm_booleanValue_0")) {
                logoValid <- FALSE
            } else {
                JR.send(this$logo, "jm_processLogoFile_0")
            }
            if (!JR.send(titleValid, "jm_booleanValue_0") && !JR.send(logoValid, "jm_booleanValue_0")) {
                valid <- FALSE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("HeadingValidation: ", JR.str(valid)), this, JR.get(this$commonStrings, "IS_VALID"))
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
JR.defineMethod(HeadingValidation.jclass, "jm_isValid_0", HeadingValidation.jvm_isValid_0)

HeadingValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            titleValid <- TRUE
            logoValid <- TRUE
            stringBuffer <- StringMaker.jnew_0()
            if (!JR.send(JR.send(this$title, "jm_isValid_0"), "jm_booleanValue_0")) {
                titleValid <- FALSE
            }
            if (!JR.send(JR.send(this$logo, "jm_isValid_0"), "jm_booleanValue_0")) {
                logoValid <- FALSE
            }
            if (!JR.send(titleValid, "jm_booleanValue_0") && !JR.send(logoValid, "jm_booleanValue_0")) {
                valid <- FALSE
            }
            if (!JR.send(valid, "jm_booleanValue_0")) {
                JR.send(stringBuffer, "jm_append_1", "Include a title and/or logo for the header.")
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
JR.defineMethod(HeadingValidation.jclass, "jm_validationInfo_0", HeadingValidation.jvm_validationInfo_0)

HeadingValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(HeadingValidation.jclass, "jm_toValidationInfoDoc_0", HeadingValidation.jvm_toValidationInfoDoc_0)

HeadingValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(HeadingValidation.jclass, "jm_toValidationInfoNode_1", HeadingValidation.jvm_toValidationInfoNode_1)

HeadingValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", HeadingData.jstatic_NAME())
        JR.send(node, "jm_appendChild_1", JR.send(this$logo, "jm_toXmlNode_1", document))
        JR.send(node, "jm_appendChild_1", JR.send(this$title, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(HeadingValidation.jclass, "jm_toXmlNode_1", HeadingValidation.jvm_toXmlNode_1)



