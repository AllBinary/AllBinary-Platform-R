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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

TitleValidation.jclass <- JR.newClass("TitleValidation", function() TitleView.jclass, function() list(ValidationInterface.jclass),
    list(logUtil = NULL), FALSE)
TitleValidation.jclinitDone <- FALSE
TitleValidation.jclinit <- function() {
    if (!TitleValidation.jclinitDone) {
        TitleValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TitleValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TitleValidation.jinit_0 <- function(this) {
        TitleView.jinit_0(this)
        TitleValidation.jfields(this)
    invisible(this)
}
TitleValidation.jnew_0 <- function() { this <- JR.newObject(TitleValidation.jclass); TitleValidation.jinit_0(this); this }

TitleValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TitleValidation.jnew_1 <- function(jp1) { this <- JR.newObject(TitleValidation.jclass); TitleValidation.jinit_1(this, jp1); this }

TitleValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "TitleValidation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            valid <- TRUE
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", JR.send(this, "jm_getTitle_0"), 1, JR.get(TitleData.jm_getInstance_0(), "MAXLEN"))) {
                valid <- FALSE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TitleValidation: ", JR.str(valid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TitleValidation.jclass, "jm_isValid_0", TitleValidation.jvm_isValid_0)

TitleValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Title is not valid.")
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
JR.defineMethod(TitleValidation.jclass, "jm_validationInfo_0", TitleValidation.jvm_validationInfo_0)

TitleValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TitleValidation.jclass, "jm_toValidationInfoDoc_0", TitleValidation.jvm_toValidationInfoDoc_0)

TitleValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(TitleValidation.jclass, "jm_toValidationInfoNode_1", TitleValidation.jvm_toValidationInfoNode_1)



