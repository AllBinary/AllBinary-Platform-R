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
# package views.generic.order

ValidationView.jclass <- JR.newClass("ValidationView", function() OrderView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
ValidationView.jclinitDone <- FALSE
ValidationView.jclinit <- function() {
    if (!ValidationView.jclinitDone) {
        ValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ValidationView.jinit_1 <- function(this, transformInfoInterface) {
        OrderView.jinit_1(this, transformInfoInterface)
        ValidationView.jfields(this)
    invisible(this)
}
ValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(ValidationView.jclass); ValidationView.jinit_1(this, jp1); this }

ValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.same(JR.send(this$order, "jm_isIdValid_0"), FALSE)) {
                return(FALSE)
            } else {
                this$orderHistory <- OrderHistoryFactory.jm_getInstance_1(JR.send(this$order, "jm_getId_0"))
                if (is.null(this$orderHistory) || JR.same(JR.send(this$orderHistory, "jm_isValid_0"), FALSE)) {
                    return(FALSE)
                }
                orderItems <- OrderItemsEntity.jnew_0()
                this$basketReview <- JR.send(orderItems, "jm_getBasketReview_1", JR.send(this$order, "jm_getId_0"))
                if (is.null(this$basketReview) || JR.same(JR.send(this$basketReview, "jm_isValid_0"), FALSE)) {
                    return(FALSE)
                }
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
JR.defineMethod(ValidationView.jclass, "jm_isValid_0", ValidationView.jvm_isValid_0)

ValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (JR.same(JR.send(this$order, "jm_isIdValid_0"), FALSE)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$order, "jm_getIdValidationInfo_0"))
            } else {
                this$orderHistory <- OrderHistoryFactory.jm_getInstance_1(JR.send(this$order, "jm_getId_0"))
                if (is.null(this$orderHistory) || JR.same(JR.send(this$orderHistory, "jm_isValid_0"), FALSE)) {
                    JR.send(stringBuffer, "jm_append_1", "Order History data error for: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this$order, "jm_getId_0"))
                    JR.send(stringBuffer, "jm_append_1", "<br />")
                }
                orderItems <- OrderItemsEntity.jnew_0()
                this$basketReview <- JR.send(orderItems, "jm_getBasketReview_1", JR.send(this$order, "jm_getId_0"))
                if (is.null(this$basketReview)) {
                    JR.send(stringBuffer, "jm_append_1", "Order Items data error - does not exist for: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this$order, "jm_getId_0"))
                    JR.send(stringBuffer, "jm_append_1", "<br />")
                } else if (JR.same(JR.send(this$basketReview, "jm_isValid_0"), FALSE)) {
                    JR.send(stringBuffer, "jm_append_1", "Order Items data error - not valid for: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this$order, "jm_getId_0"))
                    JR.send(stringBuffer, "jm_append_1", "<br />")
                }
            }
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
JR.defineMethod(ValidationView.jclass, "jm_validationInfo_0", ValidationView.jvm_validationInfo_0)

ValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ValidationView.jclass, "jm_toValidationInfoDoc_0", ValidationView.jvm_toValidationInfoDoc_0)

ValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(ValidationView.jclass, "jm_toValidationInfoNode_1", ValidationView.jvm_toValidationInfoNode_1)

ValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(ValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(ValidationView.jclass, "jm_getTransformInfoInterface_0", ValidationView.jvm_getTransformInfoInterface_0)



