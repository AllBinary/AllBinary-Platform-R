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

BillingAddressHelperFactory.jclass <- JR.newClass("BillingAddressHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BillingAddressHelperFactory.jcell_CLASSNAME <- NULL
BillingAddressHelperFactory.jcell_FACTORYNAME <- NULL
BillingAddressHelperFactory.jclinitDone <- FALSE
BillingAddressHelperFactory.jclinit <- function() {
    if (!BillingAddressHelperFactory.jclinitDone) {
        BillingAddressHelperFactory.jclinitDone <<- TRUE
        BillingAddressHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BillingAddressHelper"
        BillingAddressHelperFactory.jcell_FACTORYNAME <<- "BillingAddressHelperFactory"
    }
    invisible(NULL)
}
BillingAddressHelperFactory.jstatic_CLASSNAME <- function() { BillingAddressHelperFactory.jclinit(); BillingAddressHelperFactory.jcell_CLASSNAME }
BillingAddressHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BillingAddressHelperFactory.jclinit(); BillingAddressHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BillingAddressHelperFactory.jstatic_FACTORYNAME <- function() { BillingAddressHelperFactory.jclinit(); BillingAddressHelperFactory.jcell_FACTORYNAME }
BillingAddressHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BillingAddressHelperFactory.jclinit(); BillingAddressHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BillingAddressHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BillingAddressHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BillingAddressHelperFactory.jfields(this)
    invisible(this)
}
BillingAddressHelperFactory.jnew_0 <- function() { this <- JR.newObject(BillingAddressHelperFactory.jclass); BillingAddressHelperFactory.jinit_0(this); this }

BillingAddressHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BillingAddressHelperFactory.jstatic_FACTORYNAME(), BillingAddressHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BillingAddressHelperFactory.jclass, "jm_getInstance_2", BillingAddressHelperFactory.jvm_getInstance_2)



