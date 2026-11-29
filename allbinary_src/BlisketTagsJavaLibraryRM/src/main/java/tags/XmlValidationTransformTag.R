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

XmlValidationTransformTag.jclass <- JR.newClass("XmlValidationTransformTag", function() TransformTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
XmlValidationTransformTag.jclinitDone <- FALSE
XmlValidationTransformTag.jclinit <- function() {
    if (!XmlValidationTransformTag.jclinitDone) {
        XmlValidationTransformTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlValidationTransformTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

XmlValidationTransformTag.jinit_0 <- function(this) {
    TransformTag.jinit_0(this)
    XmlValidationTransformTag.jfields(this)
    invisible(this)
}
XmlValidationTransformTag.jnew_0 <- function() { this <- JR.newObject(XmlValidationTransformTag.jclass); XmlValidationTransformTag.jinit_0(this); this }

XmlValidationTransformTag.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(XmlValidationTransformTag.jclass, "jm_isValid_0", XmlValidationTransformTag.jvm_isValid_0)

XmlValidationTransformTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setHelper_0")
            if (JR.send(this, "jm_isValid_0")) {
                JR.sendSuper(XmlValidationTransformTag.jclass, this, "jm_doStartTag_0")
                return(this$EVAL_BODY_INCLUDE)
            } else {
                JR.sendSuper(XmlValidationTransformTag.jclass, this, "jm_doStartTag_0")
                return(this$SKIP_BODY)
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
JR.defineMethod(XmlValidationTransformTag.jclass, "jm_doStartTag_0", XmlValidationTransformTag.jvm_doStartTag_0)



