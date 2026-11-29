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

PaymentProcessHelperFactory.jclass <- JR.newClass("PaymentProcessHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PaymentProcessHelperFactory.jcell_CLASSNAME <- NULL
PaymentProcessHelperFactory.jcell_FACTORYNAME <- NULL
PaymentProcessHelperFactory.jclinitDone <- FALSE
PaymentProcessHelperFactory.jclinit <- function() {
    if (!PaymentProcessHelperFactory.jclinitDone) {
        PaymentProcessHelperFactory.jclinitDone <<- TRUE
        PaymentProcessHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PaymentProcessHelper"
        PaymentProcessHelperFactory.jcell_FACTORYNAME <<- "PaymentProcessFactory"
    }
    invisible(NULL)
}
PaymentProcessHelperFactory.jstatic_CLASSNAME <- function() { PaymentProcessHelperFactory.jclinit(); PaymentProcessHelperFactory.jcell_CLASSNAME }
PaymentProcessHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PaymentProcessHelperFactory.jclinit(); PaymentProcessHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PaymentProcessHelperFactory.jstatic_FACTORYNAME <- function() { PaymentProcessHelperFactory.jclinit(); PaymentProcessHelperFactory.jcell_FACTORYNAME }
PaymentProcessHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PaymentProcessHelperFactory.jclinit(); PaymentProcessHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PaymentProcessHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentProcessHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentProcessHelperFactory.jfields(this)
    invisible(this)
}
PaymentProcessHelperFactory.jnew_0 <- function() { this <- JR.newObject(PaymentProcessHelperFactory.jclass); PaymentProcessHelperFactory.jinit_0(this); this }

PaymentProcessHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PaymentProcessHelperFactory.jstatic_FACTORYNAME(), PaymentProcessHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PaymentProcessHelperFactory.jclass, "jm_getInstance_2", PaymentProcessHelperFactory.jvm_getInstance_2)



