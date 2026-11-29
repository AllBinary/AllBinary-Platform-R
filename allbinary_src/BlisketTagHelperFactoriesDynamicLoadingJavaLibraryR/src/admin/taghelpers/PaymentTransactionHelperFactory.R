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

PaymentTransactionHelperFactory.jclass <- JR.newClass("PaymentTransactionHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PaymentTransactionHelperFactory.jcell_CLASSNAME <- NULL
PaymentTransactionHelperFactory.jcell_FACTORYNAME <- NULL
PaymentTransactionHelperFactory.jclinitDone <- FALSE
PaymentTransactionHelperFactory.jclinit <- function() {
    if (!PaymentTransactionHelperFactory.jclinitDone) {
        PaymentTransactionHelperFactory.jclinitDone <<- TRUE
        PaymentTransactionHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PaymentTransactionHelper"
        PaymentTransactionHelperFactory.jcell_FACTORYNAME <<- "PaymentTransactionFactory"
    }
    invisible(NULL)
}
PaymentTransactionHelperFactory.jstatic_CLASSNAME <- function() { PaymentTransactionHelperFactory.jclinit(); PaymentTransactionHelperFactory.jcell_CLASSNAME }
PaymentTransactionHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PaymentTransactionHelperFactory.jclinit(); PaymentTransactionHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PaymentTransactionHelperFactory.jstatic_FACTORYNAME <- function() { PaymentTransactionHelperFactory.jclinit(); PaymentTransactionHelperFactory.jcell_FACTORYNAME }
PaymentTransactionHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PaymentTransactionHelperFactory.jclinit(); PaymentTransactionHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PaymentTransactionHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentTransactionHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionHelperFactory.jfields(this)
    invisible(this)
}
PaymentTransactionHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionHelperFactory.jclass); PaymentTransactionHelperFactory.jinit_0(this); this }

PaymentTransactionHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PaymentTransactionHelperFactory.jstatic_FACTORYNAME(), PaymentTransactionHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PaymentTransactionHelperFactory.jclass, "jm_getInstance_2", PaymentTransactionHelperFactory.jvm_getInstance_2)



