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

ShippingAddressHelperFactory.jclass <- JR.newClass("ShippingAddressHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
ShippingAddressHelperFactory.jcell_CLASSNAME <- NULL
ShippingAddressHelperFactory.jcell_FACTORYNAME <- NULL
ShippingAddressHelperFactory.jclinitDone <- FALSE
ShippingAddressHelperFactory.jclinit <- function() {
    if (!ShippingAddressHelperFactory.jclinitDone) {
        ShippingAddressHelperFactory.jclinitDone <<- TRUE
        ShippingAddressHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.ShippingAddressHelper"
        ShippingAddressHelperFactory.jcell_FACTORYNAME <<- "ShippingAddressHelperFactory"
    }
    invisible(NULL)
}
ShippingAddressHelperFactory.jstatic_CLASSNAME <- function() { ShippingAddressHelperFactory.jclinit(); ShippingAddressHelperFactory.jcell_CLASSNAME }
ShippingAddressHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { ShippingAddressHelperFactory.jclinit(); ShippingAddressHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
ShippingAddressHelperFactory.jstatic_FACTORYNAME <- function() { ShippingAddressHelperFactory.jclinit(); ShippingAddressHelperFactory.jcell_FACTORYNAME }
ShippingAddressHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { ShippingAddressHelperFactory.jclinit(); ShippingAddressHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

ShippingAddressHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

ShippingAddressHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingAddressHelperFactory.jfields(this)
    invisible(this)
}
ShippingAddressHelperFactory.jnew_0 <- function() { this <- JR.newObject(ShippingAddressHelperFactory.jclass); ShippingAddressHelperFactory.jinit_0(this); this }

ShippingAddressHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(ShippingAddressHelperFactory.jstatic_FACTORYNAME(), ShippingAddressHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(ShippingAddressHelperFactory.jclass, "jm_getInstance_2", ShippingAddressHelperFactory.jvm_getInstance_2)



