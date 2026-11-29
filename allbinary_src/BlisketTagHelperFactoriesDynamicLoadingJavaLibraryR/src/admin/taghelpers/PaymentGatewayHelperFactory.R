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

PaymentGatewayHelperFactory.jclass <- JR.newClass("PaymentGatewayHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PaymentGatewayHelperFactory.jcell_CLASSNAME <- NULL
PaymentGatewayHelperFactory.jcell_FACTORYNAME <- NULL
PaymentGatewayHelperFactory.jclinitDone <- FALSE
PaymentGatewayHelperFactory.jclinit <- function() {
    if (!PaymentGatewayHelperFactory.jclinitDone) {
        PaymentGatewayHelperFactory.jclinitDone <<- TRUE
        PaymentGatewayHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PaymentGatewayHelper"
        PaymentGatewayHelperFactory.jcell_FACTORYNAME <<- "PaymentGatewayFactory"
    }
    invisible(NULL)
}
PaymentGatewayHelperFactory.jstatic_CLASSNAME <- function() { PaymentGatewayHelperFactory.jclinit(); PaymentGatewayHelperFactory.jcell_CLASSNAME }
PaymentGatewayHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PaymentGatewayHelperFactory.jclinit(); PaymentGatewayHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PaymentGatewayHelperFactory.jstatic_FACTORYNAME <- function() { PaymentGatewayHelperFactory.jclinit(); PaymentGatewayHelperFactory.jcell_FACTORYNAME }
PaymentGatewayHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PaymentGatewayHelperFactory.jclinit(); PaymentGatewayHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PaymentGatewayHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentGatewayHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentGatewayHelperFactory.jfields(this)
    invisible(this)
}
PaymentGatewayHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayHelperFactory.jclass); PaymentGatewayHelperFactory.jinit_0(this); this }

PaymentGatewayHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PaymentGatewayHelperFactory.jstatic_FACTORYNAME(), PaymentGatewayHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PaymentGatewayHelperFactory.jclass, "jm_getInstance_2", PaymentGatewayHelperFactory.jvm_getInstance_2)



