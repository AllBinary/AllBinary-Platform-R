#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# II
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

MetasValidation.jclass <- JR.newClass("MetasValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, storeFrontInterface = NULL, metaValidationVector = NULL), FALSE)
MetasValidation.jclinitDone <- FALSE
MetasValidation.jclinit <- function() {
    if (!MetasValidation.jclinitDone) {
        MetasValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MetasValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MetasValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
MetasValidation.jnew_1 <- function(jp1) { this <- JR.newObject(MetasValidation.jclass); MetasValidation.jinit_1(this, jp1); this }

MetasValidation.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(MetasValidation.jclass, "jm_isValid_0", MetasValidation.jvm_isValid_0)

MetasValidation.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(MetasValidation.jclass, "jm_validationInfo_0", MetasValidation.jvm_validationInfo_0)

MetasValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(MetasValidation.jclass, "jm_toValidationInfoDoc_0", MetasValidation.jvm_toValidationInfoDoc_0)

MetasValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(MetasValidation.jclass, "jm_toValidationInfoNode_1", MetasValidation.jvm_toValidationInfoNode_1)

MetasValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(HtmlMetasData.jm_getInstance_0(), "NAME"))
        metaArray <- JR.send(this$metaValidationVector, "jm_toArrayType_1", JR.newArray(NULL, JR.send(this$metaValidationVector, "jm_size_0")))
        size <- JR.alength(metaArray)
        {
            i <- 0
            while (i < size) {
            metaValidation <- JR.aget(metaArray, i)
            JR.send(node, "jm_appendChild_1", JR.send(metaValidation, "jm_toXmlNode_1", document))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(MetasValidation.jclass, "jm_toXmlNode_1", MetasValidation.jvm_toXmlNode_1)



