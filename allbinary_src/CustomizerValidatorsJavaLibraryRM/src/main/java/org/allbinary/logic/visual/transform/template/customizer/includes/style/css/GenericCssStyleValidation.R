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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css

GenericCssStyleValidation.jclass <- JR.newClass("GenericCssStyleValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL), FALSE)
GenericCssStyleValidation.jclinitDone <- FALSE
GenericCssStyleValidation.jclinit <- function() {
    if (!GenericCssStyleValidation.jclinitDone) {
        GenericCssStyleValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericCssStyleValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

GenericCssStyleValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    GenericCssStyleValidation.jfields(this)
    invisible(this)
}
GenericCssStyleValidation.jnew_0 <- function() { this <- JR.newObject(GenericCssStyleValidation.jclass); GenericCssStyleValidation.jinit_0(this); this }

GenericCssStyleValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
GenericCssStyleValidation.jnew_1 <- function(jp1) { this <- JR.newObject(GenericCssStyleValidation.jclass); GenericCssStyleValidation.jinit_1(this, jp1); this }

GenericCssStyleValidation.jvm_getFormData_1 <- function(this, hashMap) {
}
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_getFormData_1", GenericCssStyleValidation.jvm_getFormData_1)

GenericCssStyleValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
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
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_isValid_0", GenericCssStyleValidation.jvm_isValid_0)

GenericCssStyleValidation.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_validationInfo_0", GenericCssStyleValidation.jvm_validationInfo_0)

GenericCssStyleValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_toValidationInfoDoc_0", GenericCssStyleValidation.jvm_toValidationInfoDoc_0)

GenericCssStyleValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_toValidationInfoNode_1", GenericCssStyleValidation.jvm_toValidationInfoNode_1)

GenericCssStyleValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(BodyData.jm_getInstance_0(), "NAME"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        return(node)
}
JR.defineMethod(GenericCssStyleValidation.jclass, "jm_toXmlNode_1", GenericCssStyleValidation.jvm_toXmlNode_1)



