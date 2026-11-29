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

ShippingHelperFactory.jclass <- JR.newClass("ShippingHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
ShippingHelperFactory.jcell_CLASSNAME <- NULL
ShippingHelperFactory.jcell_FACTORYNAME <- NULL
ShippingHelperFactory.jclinitDone <- FALSE
ShippingHelperFactory.jclinit <- function() {
    if (!ShippingHelperFactory.jclinitDone) {
        ShippingHelperFactory.jclinitDone <<- TRUE
        ShippingHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.ShippingHelper"
        ShippingHelperFactory.jcell_FACTORYNAME <<- "ShippingHelperFactory"
    }
    invisible(NULL)
}
ShippingHelperFactory.jstatic_CLASSNAME <- function() { ShippingHelperFactory.jclinit(); ShippingHelperFactory.jcell_CLASSNAME }
ShippingHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { ShippingHelperFactory.jclinit(); ShippingHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
ShippingHelperFactory.jstatic_FACTORYNAME <- function() { ShippingHelperFactory.jclinit(); ShippingHelperFactory.jcell_FACTORYNAME }
ShippingHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { ShippingHelperFactory.jclinit(); ShippingHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

ShippingHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

ShippingHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingHelperFactory.jfields(this)
    invisible(this)
}
ShippingHelperFactory.jnew_0 <- function() { this <- JR.newObject(ShippingHelperFactory.jclass); ShippingHelperFactory.jinit_0(this); this }

ShippingHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(ShippingHelperFactory.jstatic_FACTORYNAME(), ShippingHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(ShippingHelperFactory.jclass, "jm_getInstance_2", ShippingHelperFactory.jvm_getInstance_2)



