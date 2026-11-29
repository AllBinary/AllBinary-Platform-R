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
# package tags

ValidationTransformTag.jclass <- JR.newClass("ValidationTransformTag", function() TransformTag.jclass, function() list(),
    list(logUtil = NULL, xslFile = NULL, logic = FALSE), FALSE)
ValidationTransformTag.jclinitDone <- FALSE
ValidationTransformTag.jclinit <- function() {
    if (!ValidationTransformTag.jclinitDone) {
        ValidationTransformTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ValidationTransformTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ValidationTransformTag.jinit_0 <- function(this) {
        TransformTag.jinit_1(this, ValidatedViewHelperFactory.jnew_0())
        ValidationTransformTag.jfields(this)
        this$logic <- TRUE
    invisible(this)
}
ValidationTransformTag.jnew_0 <- function() { this <- JR.newObject(ValidationTransformTag.jclass); ValidationTransformTag.jinit_0(this); this }

ValidationTransformTag.jvm_setXsl_1 <- function(this, value) {
        this$xslFile <- value
        JR.send(this, "jm_setTemplateFile_1", this$xslFile)
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_setXsl_1", ValidationTransformTag.jvm_setXsl_1)

ValidationTransformTag.jvm_setLogic_1 <- function(this, logic) {
        this$logic <- logic
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_setLogic_1", ValidationTransformTag.jvm_setLogic_1)

ValidationTransformTag.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "IS_VALID"), NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_isValid_0", ValidationTransformTag.jvm_isValid_0)

ValidationTransformTag.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            addressHelperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "validationInfo", NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "validationInfo()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_validationInfo_0", ValidationTransformTag.jvm_validationInfo_0)

ValidationTransformTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                stringBuffer <- StringMaker.jnew_0()
                request <- JR.send(this$pageContext, "jm_getRequest_0")
                JR.send(stringBuffer, "jm_append_1", "ValidationViewTag Start For: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", "\nView FIle: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
                JR.send(stringBuffer, "jm_append_1", "\nRequest URI: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(request, "jm_getRequestURI_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            JR.send(this, "jm_setHelper_0")
            if (JR.send(this, "jm_isValid_0")) {
                JR.sendSuper(ValidationTransformTag.jclass, this, "jm_doStartTag_0")
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "View File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
                    JR.send(stringBuffer, "jm_append_1", "\nLogic includes body if true=")
                    JR.send(stringBuffer, "jm_appendboolean_1", this$logic)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
                }
                if (this$logic) {
                    return(TransformTag.jstatic_EVAL_BODY_INCLUDE())
                } else {
                    return(TransformTag.jstatic_SKIP_BODY())
                }
            } else {
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_validationInfo_0"))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "View File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
                    JR.send(stringBuffer, "jm_append_1", "\nisValid()=false")
                    JR.send(stringBuffer, "jm_append_1", "\nLogic skips body if true=")
                    JR.send(stringBuffer, "jm_appendboolean_1", this$logic)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
                }
                if (this$logic) {
                    return(TransformTag.jstatic_SKIP_BODY())
                } else {
                    return(TransformTag.jstatic_EVAL_BODY_INCLUDE())
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(TransformTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_doStartTag_0", ValidationTransformTag.jvm_doStartTag_0)

ValidationTransformTag.jvm_doEndTag_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", "Tag Ended", this, "doEndTag")
        }
        this$logic <- TRUE
        return(JR.sendSuper(ValidationTransformTag.jclass, this, "jm_doEndTag_0"))
}
JR.defineMethod(ValidationTransformTag.jclass, "jm_doEndTag_0", ValidationTransformTag.jvm_doEndTag_0)



