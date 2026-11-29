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
# package org.allbinary.business.user.commerce.shipping

ShippingMethodData.jclass <- JR.newClass("ShippingMethodData", function() JObject.jclass, function() list(),
    list(), FALSE)
ShippingMethodData.jcell_DESCRIPTION <- NULL
ShippingMethodData.jcell_DEFAULT <- NULL
ShippingMethodData.jcell_NAME <- NULL
ShippingMethodData.jcell_GROUP <- NULL
ShippingMethodData.jcell_COST <- NULL
ShippingMethodData.jclinitDone <- FALSE
ShippingMethodData.jclinit <- function() {
    if (!ShippingMethodData.jclinitDone) {
        ShippingMethodData.jclinitDone <<- TRUE
        ShippingMethodData.jcell_DESCRIPTION <<- "SHIPPINGMETHOD_DESCRIPTION"
        ShippingMethodData.jcell_DEFAULT <<- "SHIPPINGMETHOD_DEFAULT"
        ShippingMethodData.jcell_NAME <<- "SHIPPINGMETHOD_NAME"
        ShippingMethodData.jcell_GROUP <<- "SHIPPINGMETHOD_GROUP"
        ShippingMethodData.jcell_COST <<- "SHIPPINGMETHOD_COST"
    }
    invisible(NULL)
}
ShippingMethodData.jstatic_DESCRIPTION <- function() { ShippingMethodData.jclinit(); ShippingMethodData.jcell_DESCRIPTION }
ShippingMethodData.jsetstatic_DESCRIPTION <- function(jvalue) { ShippingMethodData.jclinit(); ShippingMethodData.jcell_DESCRIPTION <<- jvalue; invisible(jvalue) }
ShippingMethodData.jstatic_DEFAULT <- function() { ShippingMethodData.jclinit(); ShippingMethodData.jcell_DEFAULT }
ShippingMethodData.jsetstatic_DEFAULT <- function(jvalue) { ShippingMethodData.jclinit(); ShippingMethodData.jcell_DEFAULT <<- jvalue; invisible(jvalue) }
ShippingMethodData.jstatic_NAME <- function() { ShippingMethodData.jclinit(); ShippingMethodData.jcell_NAME }
ShippingMethodData.jsetstatic_NAME <- function(jvalue) { ShippingMethodData.jclinit(); ShippingMethodData.jcell_NAME <<- jvalue; invisible(jvalue) }
ShippingMethodData.jstatic_GROUP <- function() { ShippingMethodData.jclinit(); ShippingMethodData.jcell_GROUP }
ShippingMethodData.jsetstatic_GROUP <- function(jvalue) { ShippingMethodData.jclinit(); ShippingMethodData.jcell_GROUP <<- jvalue; invisible(jvalue) }
ShippingMethodData.jstatic_COST <- function() { ShippingMethodData.jclinit(); ShippingMethodData.jcell_COST }
ShippingMethodData.jsetstatic_COST <- function(jvalue) { ShippingMethodData.jclinit(); ShippingMethodData.jcell_COST <<- jvalue; invisible(jvalue) }

ShippingMethodData.jfields <- function(this) {
    invisible(NULL)
}

ShippingMethodData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingMethodData.jfields(this)
    invisible(this)
}
ShippingMethodData.jnew_0 <- function() { this <- JR.newObject(ShippingMethodData.jclass); ShippingMethodData.jinit_0(this); this }



