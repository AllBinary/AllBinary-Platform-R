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

BillingAddressesEntity.jclass <- JR.newClass("BillingAddressesEntity", function() StreetAddressesEntity.jclass, function() list(),
    list(TABLENAME = NULL), FALSE)
BillingAddressesEntity.jclinitDone <- FALSE
BillingAddressesEntity.jclinit <- function() {
    if (!BillingAddressesEntity.jclinitDone) {
        BillingAddressesEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BillingAddressesEntity.jfields <- function(this) {
    this$TABLENAME <- "billing"
    invisible(NULL)
}

BillingAddressesEntity.jinit_1 <- function(this, userName) {
        StreetAddressesEntity.jinit_1(this, userName)
        BillingAddressesEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$TABLENAME)
    invisible(this)
}
BillingAddressesEntity.jnew_1 <- function(jp1) { this <- JR.newObject(BillingAddressesEntity.jclass); BillingAddressesEntity.jinit_1(this, jp1); this }



