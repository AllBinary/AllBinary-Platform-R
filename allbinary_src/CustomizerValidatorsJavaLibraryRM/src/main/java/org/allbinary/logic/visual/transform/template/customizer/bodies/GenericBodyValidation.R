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
# package org.allbinary.logic.visual.transform.template.customizer.bodies

GenericBodyValidation.jclass <- JR.newClass("GenericBodyValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, body = NULL), FALSE)
GenericBodyValidation.jclinitDone <- FALSE
GenericBodyValidation.jclinit <- function() {
    if (!GenericBodyValidation.jclinitDone) {
        GenericBodyValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericBodyValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GenericBodyValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    GenericBodyValidation.jfields(this)
        this$body <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(this)
}
GenericBodyValidation.jnew_0 <- function() { this <- JR.newObject(GenericBodyValidation.jclass); GenericBodyValidation.jinit_0(this); this }

GenericBodyValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
GenericBodyValidation.jnew_1 <- function(jp1) { this <- JR.newObject(GenericBodyValidation.jclass); GenericBodyValidation.jinit_1(this, jp1); this }

GenericBodyValidation.jvm_getFormData_1 <- function(this, hashMap) {
        this$body <- JR.send(hashMap, "jm_get_1", JR.get(BodyData.jm_getInstance_0(), "NAME"))
}
JR.defineMethod(GenericBodyValidation.jclass, "jm_getFormData_1", GenericBodyValidation.jvm_getFormData_1)

GenericBodyValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidNotRequired_3", this$body, JR.get(BodyData.jm_getInstance_0(), "MIN"), AbSqlData.jstatic_MAXBLOB())) {
                isValid <- FALSE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("BodyValidation: ", JR.str(isValid)), this, JR.get(this$commonStrings, "IS_VALID"))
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
JR.defineMethod(GenericBodyValidation.jclass, "jm_isValid_0", GenericBodyValidation.jvm_isValid_0)

GenericBodyValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            {
                JR.send(stringBuffer, "jm_append_1", "Error: Data submitted is < ")
                JR.send(stringBuffer, "jm_appendint_1", JR.get(BodyData.jm_getInstance_0(), "MIN"))
                JR.send(stringBuffer, "jm_append_1", " or > ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXBLOB())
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
JR.defineMethod(GenericBodyValidation.jclass, "jm_validationInfo_0", GenericBodyValidation.jvm_validationInfo_0)

GenericBodyValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GenericBodyValidation.jclass, "jm_toValidationInfoDoc_0", GenericBodyValidation.jvm_toValidationInfoDoc_0)

GenericBodyValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GenericBodyValidation.jclass, "jm_toValidationInfoNode_1", GenericBodyValidation.jvm_toValidationInfoNode_1)

GenericBodyValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(BodyData.jm_getInstance_0(), "NAME"), this$body)
        return(node)
}
JR.defineMethod(GenericBodyValidation.jclass, "jm_toXmlNode_1", GenericBodyValidation.jvm_toXmlNode_1)



