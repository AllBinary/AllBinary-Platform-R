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
# package org.allbinary.data.tables.user.address.shipping

ShippingAddressesEntityFactory.jclass <- JR.newClass("ShippingAddressesEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ShippingAddressesEntityFactory.jcell_instance <- NULL
ShippingAddressesEntityFactory.jclinitDone <- FALSE
ShippingAddressesEntityFactory.jclinit <- function() {
    if (!ShippingAddressesEntityFactory.jclinitDone) {
        ShippingAddressesEntityFactory.jclinitDone <<- TRUE
        ShippingAddressesEntityFactory.jcell_instance <<- ShippingAddressesEntityFactory.jnew_0()
    }
    invisible(NULL)
}
ShippingAddressesEntityFactory.jstatic_instance <- function() { ShippingAddressesEntityFactory.jclinit(); ShippingAddressesEntityFactory.jcell_instance }
ShippingAddressesEntityFactory.jsetstatic_instance <- function(jvalue) { ShippingAddressesEntityFactory.jclinit(); ShippingAddressesEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ShippingAddressesEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ShippingAddressesEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingAddressesEntityFactory.jfields(this)
    invisible(this)
}
ShippingAddressesEntityFactory.jnew_0 <- function() { this <- JR.newObject(ShippingAddressesEntityFactory.jclass); ShippingAddressesEntityFactory.jinit_0(this); this }

ShippingAddressesEntityFactory.jm_getInstance_0 <- function() {
        return(ShippingAddressesEntityFactory.jstatic_instance())
}

ShippingAddressesEntityFactory.jvm_getInstance_1 <- function(this, userName) {
        jcaught1 <- tryCatch({
            return(ShippingAddressesEntity.jnew_1(userName))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getShippingAddressesEntityInstance()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressesEntityFactory.jclass, "jm_getInstance_1", ShippingAddressesEntityFactory.jvm_getInstance_1)



