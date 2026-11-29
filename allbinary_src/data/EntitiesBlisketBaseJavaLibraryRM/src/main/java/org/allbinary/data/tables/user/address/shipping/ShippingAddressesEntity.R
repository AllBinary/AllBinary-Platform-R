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

ShippingAddressesEntity.jclass <- JR.newClass("ShippingAddressesEntity", function() StreetAddressesEntity.jclass, function() list(),
    list(TABLENAME = NULL), FALSE)
ShippingAddressesEntity.jclinitDone <- FALSE
ShippingAddressesEntity.jclinit <- function() {
    if (!ShippingAddressesEntity.jclinitDone) {
        ShippingAddressesEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingAddressesEntity.jfields <- function(this) {
    this$TABLENAME <- "shipping"
    invisible(NULL)
}

ShippingAddressesEntity.jinit_1 <- function(this, userName) {
        StreetAddressesEntity.jinit_1(this, userName)
        ShippingAddressesEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$TABLENAME)
    invisible(this)
}
ShippingAddressesEntity.jnew_1 <- function(jp1) { this <- JR.newObject(ShippingAddressesEntity.jclass); ShippingAddressesEntity.jinit_1(this, jp1); this }



