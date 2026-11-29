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
# package tags.generic.payment

PaymentTag.jclass <- JR.newClass("PaymentTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
PaymentTag.jclinitDone <- FALSE
PaymentTag.jclinit <- function() {
    if (!PaymentTag.jclinitDone) {
        PaymentTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentTag.jfields <- function(this) {
    invisible(NULL)
}

PaymentTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    PaymentTag.jfields(this)
    invisible(this)
}
PaymentTag.jnew_0 <- function() { this <- JR.newObject(PaymentTag.jclass); PaymentTag.jinit_0(this); this }

PaymentTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setName_1", "Basic Payment View")
            JR.send(this, "jm_setObjectFile_1", "views.generic.payment.ValidationView")
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", PaymentData.jstatic_VIEW()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", PaymentData.jstatic_CHANGE()) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", PaymentData.jstatic_ADDNEW()) == 0) {
                    invisible(NULL)
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    invisible(NULL)
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    return(this$EVAL_BODY_INCLUDE)
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", PaymentData.jstatic_SELECT()) == 0) {
                    return(this$EVAL_BODY_INCLUDE)
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(PaymentTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentTag.jclass, "jm_doStartTag_0", PaymentTag.jvm_doStartTag_0)



