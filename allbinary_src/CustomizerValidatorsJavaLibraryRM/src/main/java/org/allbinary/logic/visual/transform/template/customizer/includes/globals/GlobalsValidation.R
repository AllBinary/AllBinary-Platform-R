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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

GlobalsValidation.jclass <- JR.newClass("GlobalsValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, storeFrontInterface = NULL), FALSE)
GlobalsValidation.jclinitDone <- FALSE
GlobalsValidation.jclinit <- function() {
    if (!GlobalsValidation.jclinitDone) {
        GlobalsValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GlobalsValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GlobalsValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
GlobalsValidation.jnew_1 <- function(jp1) { this <- JR.newObject(GlobalsValidation.jclass); GlobalsValidation.jinit_1(this, jp1); this }

GlobalsValidation.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(GlobalsValidation.jclass, "jm_isValid_0", GlobalsValidation.jvm_isValid_0)

GlobalsValidation.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(GlobalsValidation.jclass, "jm_validationInfo_0", GlobalsValidation.jvm_validationInfo_0)

GlobalsValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GlobalsValidation.jclass, "jm_toValidationInfoDoc_0", GlobalsValidation.jvm_toValidationInfoDoc_0)

GlobalsValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GlobalsValidation.jclass, "jm_toValidationInfoNode_1", GlobalsValidation.jvm_toValidationInfoNode_1)

GlobalsValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GlobalsData.jstatic_NAME())
        JR.send(node, "jm_appendChild_1", JR.send(StoreFrontView.jnew_1(this$storeFrontInterface), "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(GlobalsValidation.jclass, "jm_toXmlNode_1", GlobalsValidation.jvm_toXmlNode_1)



