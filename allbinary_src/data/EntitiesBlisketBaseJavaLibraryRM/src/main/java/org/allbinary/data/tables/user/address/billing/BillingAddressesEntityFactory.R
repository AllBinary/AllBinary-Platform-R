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
# package org.allbinary.data.tables.user.address.billing

BillingAddressesEntityFactory.jclass <- JR.newClass("BillingAddressesEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BillingAddressesEntityFactory.jcell_instance <- NULL
BillingAddressesEntityFactory.jclinitDone <- FALSE
BillingAddressesEntityFactory.jclinit <- function() {
    if (!BillingAddressesEntityFactory.jclinitDone) {
        BillingAddressesEntityFactory.jclinitDone <<- TRUE
        BillingAddressesEntityFactory.jcell_instance <<- BillingAddressesEntityFactory.jnew_0()
    }
    invisible(NULL)
}
BillingAddressesEntityFactory.jstatic_instance <- function() { BillingAddressesEntityFactory.jclinit(); BillingAddressesEntityFactory.jcell_instance }
BillingAddressesEntityFactory.jsetstatic_instance <- function(jvalue) { BillingAddressesEntityFactory.jclinit(); BillingAddressesEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BillingAddressesEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BillingAddressesEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BillingAddressesEntityFactory.jfields(this)
    invisible(this)
}
BillingAddressesEntityFactory.jnew_0 <- function() { this <- JR.newObject(BillingAddressesEntityFactory.jclass); BillingAddressesEntityFactory.jinit_0(this); this }

BillingAddressesEntityFactory.jm_getInstance_0 <- function() {
        return(BillingAddressesEntityFactory.jstatic_instance())
}

BillingAddressesEntityFactory.jvm_getInstance_1 <- function(this, userName) {
        jcaught1 <- tryCatch({
            return(BillingAddressesEntity.jnew_1(userName))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressesEntityFactory.jclass, "jm_getInstance_1", BillingAddressesEntityFactory.jvm_getInstance_1)



