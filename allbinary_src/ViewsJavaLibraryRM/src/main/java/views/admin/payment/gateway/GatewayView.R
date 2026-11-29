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
# package views.admin.payment.gateway

GatewayView.jclass <- JR.newClass("GatewayView", function() PaymentGatewayViewAbstract.jclass, function() list(),
    list(logUtil = NULL), FALSE)
GatewayView.jclinitDone <- FALSE
GatewayView.jclinit <- function() {
    if (!GatewayView.jclinitDone) {
        GatewayView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GatewayView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

GatewayView.jinit_1 <- function(this, transformInfoInterface) {
        PaymentGatewayViewAbstract.jinit_1(this, transformInfoInterface)
        GatewayView.jfields(this)
    invisible(this)
}
GatewayView.jnew_1 <- function(jp1) { this <- JR.newObject(GatewayView.jclass); GatewayView.jinit_1(this, jp1); this }

GatewayView.jvm_getFormData_1 <- function(this, request) {
        JR.sendSuper(GatewayView.jclass, this, "jm_getFormData_1", request)
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", JR.send(JR.send(this, "jm_getPaymentGatewayPrimaryKey_0"), "jm_getName_0"))) {
            JR.send(JR.send(this, "jm_getPaymentGatewayPrimaryKey_0"), "jm_setName_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getPaymentMethod_0"))
        }
}
JR.defineMethod(GatewayView.jclass, "jm_getFormData_1", GatewayView.jvm_getFormData_1)

GatewayView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayInterface <- JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_getPaymentGatewayInterface_2", JR.send(JR.send(this, "jm_getPaymentGatewayPrimaryKey_0"), "jm_getStoreName_0"), JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_get_1", JR.send(JR.send(this, "jm_getPaymentGatewayPrimaryKey_0"), "jm_getName_0")))
            return(JR.send(PaymentGatewayComponent.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), paymentGatewayInterface), "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "edit()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GatewayView.jclass, "jm_view_0", GatewayView.jvm_view_0)



