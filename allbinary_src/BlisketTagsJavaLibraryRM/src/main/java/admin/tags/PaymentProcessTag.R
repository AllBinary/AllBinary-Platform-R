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
# package admin.tags

PaymentProcessTag.jclass <- JR.newClass("PaymentProcessTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentProcessTag.jclinitDone <- FALSE
PaymentProcessTag.jclinit <- function() {
    if (!PaymentProcessTag.jclinitDone) {
        PaymentProcessTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentProcessTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentProcessTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    PaymentProcessTag.jfields(this)
    invisible(this)
}
PaymentProcessTag.jnew_0 <- function() { this <- JR.newObject(PaymentProcessTag.jclass); PaymentProcessTag.jinit_0(this); this }

PaymentProcessTag.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(PaymentProcessHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "PROCESS"), NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "LicensingException", this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentProcessTag.jclass, "jm_process_0", PaymentProcessTag.jvm_process_0)

PaymentProcessTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0) {
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(JR.send(this, "jm_process_0")), "<br />"))
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0) {
                    return(this$SKIP_BODY)
                } else {
                    return(this$EVAL_BODY_INCLUDE)
                }
            } else {
                JR.throw(Exception.jnew_1("No Such Payment Processing Command"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentProcessTag.jclass, "jm_doStartTag_0", PaymentProcessTag.jvm_doStartTag_0)



