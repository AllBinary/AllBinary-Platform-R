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

PaymentHelperFactory.jclass <- JR.newClass("PaymentHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PaymentHelperFactory.jcell_CLASSNAME <- NULL
PaymentHelperFactory.jcell_FACTORYNAME <- NULL
PaymentHelperFactory.jclinitDone <- FALSE
PaymentHelperFactory.jclinit <- function() {
    if (!PaymentHelperFactory.jclinitDone) {
        PaymentHelperFactory.jclinitDone <<- TRUE
        PaymentHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PaymentHelper"
        PaymentHelperFactory.jcell_FACTORYNAME <<- "PaymentHelperFactory"
    }
    invisible(NULL)
}
PaymentHelperFactory.jstatic_CLASSNAME <- function() { PaymentHelperFactory.jclinit(); PaymentHelperFactory.jcell_CLASSNAME }
PaymentHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PaymentHelperFactory.jclinit(); PaymentHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PaymentHelperFactory.jstatic_FACTORYNAME <- function() { PaymentHelperFactory.jclinit(); PaymentHelperFactory.jcell_FACTORYNAME }
PaymentHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PaymentHelperFactory.jclinit(); PaymentHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PaymentHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentHelperFactory.jfields(this)
    invisible(this)
}
PaymentHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentHelperFactory.jclass); PaymentHelperFactory.jinit_0(this); this }

PaymentHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PaymentHelperFactory.jstatic_FACTORYNAME(), PaymentHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PaymentHelperFactory.jclass, "jm_getInstance_2", PaymentHelperFactory.jvm_getInstance_2)



