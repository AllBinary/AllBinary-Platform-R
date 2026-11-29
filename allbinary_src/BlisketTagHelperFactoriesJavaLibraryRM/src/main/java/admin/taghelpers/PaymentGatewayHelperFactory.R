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
# package admin.taghelpers

PaymentGatewayHelperFactory.jclass <- JR.newClass("PaymentGatewayHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentGatewayHelperFactory.jclinitDone <- FALSE
PaymentGatewayHelperFactory.jclinit <- function() {
    if (!PaymentGatewayHelperFactory.jclinitDone) {
        PaymentGatewayHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentGatewayHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    PaymentGatewayHelperFactory.jfields(this)
    invisible(this)
}
PaymentGatewayHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayHelperFactory.jclass); PaymentGatewayHelperFactory.jinit_0(this); this }

PaymentGatewayHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(PaymentGatewayHelper.jnew_2(hashMap, pageContext))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelperFactory.jclass, "jm_getInstance_2", PaymentGatewayHelperFactory.jvm_getInstance_2)



