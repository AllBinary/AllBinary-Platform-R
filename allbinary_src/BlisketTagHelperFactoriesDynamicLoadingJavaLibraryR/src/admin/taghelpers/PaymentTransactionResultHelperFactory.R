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

PaymentTransactionResultHelperFactory.jclass <- JR.newClass("PaymentTransactionResultHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PaymentTransactionResultHelperFactory.jcell_CLASSNAME <- NULL
PaymentTransactionResultHelperFactory.jcell_FACTORYNAME <- NULL
PaymentTransactionResultHelperFactory.jclinitDone <- FALSE
PaymentTransactionResultHelperFactory.jclinit <- function() {
    if (!PaymentTransactionResultHelperFactory.jclinitDone) {
        PaymentTransactionResultHelperFactory.jclinitDone <<- TRUE
        PaymentTransactionResultHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PaymentTransactionResultHelper"
        PaymentTransactionResultHelperFactory.jcell_FACTORYNAME <<- "PaymentTransactionResultFactory"
    }
    invisible(NULL)
}
PaymentTransactionResultHelperFactory.jstatic_CLASSNAME <- function() { PaymentTransactionResultHelperFactory.jclinit(); PaymentTransactionResultHelperFactory.jcell_CLASSNAME }
PaymentTransactionResultHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PaymentTransactionResultHelperFactory.jclinit(); PaymentTransactionResultHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME <- function() { PaymentTransactionResultHelperFactory.jclinit(); PaymentTransactionResultHelperFactory.jcell_FACTORYNAME }
PaymentTransactionResultHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PaymentTransactionResultHelperFactory.jclinit(); PaymentTransactionResultHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PaymentTransactionResultHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentTransactionResultHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionResultHelperFactory.jfields(this)
    invisible(this)
}
PaymentTransactionResultHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionResultHelperFactory.jclass); PaymentTransactionResultHelperFactory.jinit_0(this); this }

PaymentTransactionResultHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME(), PaymentTransactionResultHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PaymentTransactionResultHelperFactory.jclass, "jm_getInstance_2", PaymentTransactionResultHelperFactory.jvm_getInstance_2)



