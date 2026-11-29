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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

FontFamilyValidation.jclass <- JR.newClass("FontFamilyValidation", function() FontFamilyView.jclass, function() list(ValidationInterface.jclass),
    list(logUtil = NULL), FALSE)
FontFamilyValidation.jclinitDone <- FALSE
FontFamilyValidation.jclinit <- function() {
    if (!FontFamilyValidation.jclinitDone) {
        FontFamilyValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FontFamilyValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

FontFamilyValidation.jinit_0 <- function(this) {
        FontFamilyView.jinit_0(this)
        FontFamilyValidation.jfields(this)
    invisible(this)
}
FontFamilyValidation.jnew_0 <- function() { this <- JR.newObject(FontFamilyValidation.jclass); FontFamilyValidation.jinit_0(this); this }

FontFamilyValidation.jinit_1 <- function(this, node) {
        FontFamilyView.jinit_1(this, node)
        FontFamilyValidation.jfields(this)
    invisible(this)
}
FontFamilyValidation.jnew_1 <- function(jp1) { this <- JR.newObject(FontFamilyValidation.jclass); FontFamilyValidation.jinit_1(this, jp1); this }

FontFamilyValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "FontFamilyValidation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("CssValidation: ", JR.str(valid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate data", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FontFamilyValidation.jclass, "jm_isValid_0", FontFamilyValidation.jvm_isValid_0)

FontFamilyValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Css Font Family Property Validation Error")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation info error", this, "validationInfo()", e)
            }
            return("Error Validating Data")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FontFamilyValidation.jclass, "jm_validationInfo_0", FontFamilyValidation.jvm_validationInfo_0)

FontFamilyValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(FontFamilyValidation.jclass, "jm_toValidationInfoDoc_0", FontFamilyValidation.jvm_toValidationInfoDoc_0)

FontFamilyValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(FontFamilyValidation.jclass, "jm_toValidationInfoNode_1", FontFamilyValidation.jvm_toValidationInfoNode_1)



