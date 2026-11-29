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
# package taghelpers

ValidationViewHelper.jclass <- JR.newClass("ValidationViewHelper", function() ViewHelper.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, viewInterface = NULL), FALSE)
ValidationViewHelper.jclinitDone <- FALSE
ValidationViewHelper.jclinit <- function() {
    if (!ValidationViewHelper.jclinitDone) {
        ValidationViewHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ValidationViewHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ValidationViewHelper.jinit_2 <- function(this, hashMap, pageContext) {
        ViewHelper.jinit_2(this, hashMap, pageContext)
        ValidationViewHelper.jfields(this)
        this$viewInterface <- JR.send(this, "jm_getViewObject_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
ValidationViewHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ValidationViewHelper.jclass); ValidationViewHelper.jinit_2(this, jp1, jp2); this }

ValidationViewHelper.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(JR.send(this$viewInterface, "jm_isValid_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationViewHelper.jclass, "jm_isValid_0", ValidationViewHelper.jvm_isValid_0)

ValidationViewHelper.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(this$viewInterface, "jm_validationInfo_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "validationInfo()", e)
            }
            return("Unknown Validation Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationViewHelper.jclass, "jm_validationInfo_0", ValidationViewHelper.jvm_validationInfo_0)

ValidationViewHelper.jvm_toValidationInfoDoc_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(this$viewInterface, "jm_toValidationInfoDoc_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toValidationInfoDoc()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationViewHelper.jclass, "jm_toValidationInfoDoc_0", ValidationViewHelper.jvm_toValidationInfoDoc_0)

ValidationViewHelper.jvm_toValidationInfoNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            return(JR.send(this$viewInterface, "jm_toValidationInfoNode_1", document))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toValidationInfoNode()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationViewHelper.jclass, "jm_toValidationInfoNode_1", ValidationViewHelper.jvm_toValidationInfoNode_1)



