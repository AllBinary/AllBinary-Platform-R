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
# package views.admin.payment.gateways

SelectNewView.jclass <- JR.newClass("SelectNewView", function() PaymentGatewayViewAbstract.jclass, function() list(),
    list(logUtil = NULL), FALSE)
SelectNewView.jclinitDone <- FALSE
SelectNewView.jclinit <- function() {
    if (!SelectNewView.jclinitDone) {
        SelectNewView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectNewView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

SelectNewView.jinit_1 <- function(this, transformInfoInterface) {
        PaymentGatewayViewAbstract.jinit_1(this, transformInfoInterface)
        SelectNewView.jfields(this)
    invisible(this)
}
SelectNewView.jnew_1 <- function(jp1) { this <- JR.newObject(SelectNewView.jclass); SelectNewView.jinit_1(this, jp1); this }

SelectNewView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayEntityInterface <- PaymentGatewayEntityFactory.jm_getInstance_0()
            existingGateways <- JR.send(paymentGatewayEntityInterface, "jm_findPaymentTypeVectorByStore_1", JR.send(JR.send(this, "jm_getPaymentGatewayPrimaryKey_0"), "jm_getStoreName_0"))
            allGatewaysLessExisting <- JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_difference_1", existingGateways)
            return(JR.send(PaymentGatewaysView.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), allGatewaysLessExisting), "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SelectNewView.jclass, "jm_view_0", SelectNewView.jvm_view_0)



