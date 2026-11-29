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

PaymentGatewayTag.jclass <- JR.newClass("PaymentGatewayTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentGatewayTag.jclinitDone <- FALSE
PaymentGatewayTag.jclinit <- function() {
    if (!PaymentGatewayTag.jclinitDone) {
        PaymentGatewayTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentGatewayTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    PaymentGatewayTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", PaymentGatewayHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", PaymentGatewayHelperFactory.jnew_0())
    invisible(this)
}
PaymentGatewayTag.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayTag.jclass); PaymentGatewayTag.jinit_0(this); this }

PaymentGatewayTag.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(PaymentGatewayHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "PROCESS"), NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "LicensingException", this, JR.get(this$commonStrings, "PROCESS"), e)
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayTag.jclass, "jm_process_0", PaymentGatewayTag.jvm_process_0)

PaymentGatewayTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0) {
                    output <- JR.send(this, "jm_process_0")
                    {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                    }
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0) {
                        return(this$SKIP_BODY)
                    } else {
                        return(this$EVAL_BODY_INCLUDE)
                    }
                } else {
                    return(JR.sendSuper(PaymentGatewayTag.jclass, this, "jm_doStartTag_0"))
                }
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayTag.jclass, "jm_doStartTag_0", PaymentGatewayTag.jvm_doStartTag_0)



