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
# package org.allbinary.business.user.commerce.inventory.item

Item.jclass <- JR.newClass("Item", function() BasicItem.jclass, function() list(OrderItemInterface.jclass),
    list(group = NULL, tax = NULL, shippingType = NULL, shippingCost = NULL, shippedDate = NULL, shippingAddress = NULL, special = NULL), FALSE)
Item.jclinitDone <- FALSE
Item.jclinit <- function() {
    if (!Item.jclinitDone) {
        Item.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Item.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Item.jinit_1 <- function(this, itemHashMap) {
        BasicItem.jinit_1(this, itemHashMap)
        Item.jfields(this)
        JR.send(this, "jm_setData_1", itemHashMap)
    invisible(this)
}
Item.jnew_1 <- function(jp1) { this <- JR.newObject(Item.jclass); Item.jinit_1(this, jp1); this }

Item.jinit_0 <- function(this) {
    BasicItem.jinit_0(this)
    Item.jfields(this)
        EMPTY <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        this$group <- EMPTY
        this$tax <- EMPTY
        this$shippingType <- EMPTY
        this$shippingCost <- EMPTY
        this$shippingAddress <- StreetAddress.jnew_0()
    invisible(this)
}
Item.jnew_0 <- function() { this <- JR.newObject(Item.jclass); Item.jinit_0(this); this }

Item.jvm_setData_1 <- function(this, itemHashMap) {
        this$group <- JR.send(itemHashMap, "jm_get_1", ShippingMethodData.jstatic_GROUP())
        this$tax <- JR.send(itemHashMap, "jm_get_1", OrderHistoryData.jstatic_TAX())
        this$shippingType <- JR.send(itemHashMap, "jm_get_1", ShippingMethodData.jstatic_NAME())
        this$shippingCost <- JR.send(itemHashMap, "jm_get_1", ShippingMethodData.jstatic_COST())
        this$shippedDate <- JR.send(itemHashMap, "jm_get_1", OrderHistoryData.jstatic_SHIPPEDDATE())
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_NAME(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_NAME()))
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_STREET(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_STREET()))
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_CITY(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_CITY()))
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_STATE(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_STATE()))
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_CODE(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_CODE()))
        JR.send(itemHashMap, "jm_put_2", StreetAddressData.jstatic_COUNTRY(), JR.send(itemHashMap, "jm_get_1", ShippingAddressData.jstatic_COUNTRY()))
        this$shippingAddress <- StreetAddress.jnew_1(itemHashMap)
}
JR.defineMethod(Item.jclass, "jm_setData_1", Item.jvm_setData_1)

Item.jvm_setGroup_1 <- function(this, value) {
        this$group <- value
}
JR.defineMethod(Item.jclass, "jm_setGroup_1", Item.jvm_setGroup_1)

Item.jvm_setTax_1 <- function(this, value) {
        this$tax <- value
}
JR.defineMethod(Item.jclass, "jm_setTax_1", Item.jvm_setTax_1)

Item.jvm_setShippingType_1 <- function(this, value) {
        this$shippingType <- value
}
JR.defineMethod(Item.jclass, "jm_setShippingType_1", Item.jvm_setShippingType_1)

Item.jvm_setShippingCost_1 <- function(this, value) {
        this$shippingCost <- value
}
JR.defineMethod(Item.jclass, "jm_setShippingCost_1", Item.jvm_setShippingCost_1)

Item.jvm_setShippingAddress_1 <- function(this, value) {
        this$shippingAddress <- value
}
JR.defineMethod(Item.jclass, "jm_setShippingAddress_1", Item.jvm_setShippingAddress_1)

Item.jvm_setSpecial_1 <- function(this, value) {
        this$special <- value
}
JR.defineMethod(Item.jclass, "jm_setSpecial_1", Item.jvm_setSpecial_1)

Item.jvm_getGroup_0 <- function(this) {
        return(this$group)
}
JR.defineMethod(Item.jclass, "jm_getGroup_0", Item.jvm_getGroup_0)

Item.jvm_getTax_0 <- function(this) {
        return(this$tax)
}
JR.defineMethod(Item.jclass, "jm_getTax_0", Item.jvm_getTax_0)

Item.jvm_getShippingType_0 <- function(this) {
        return(this$shippingType)
}
JR.defineMethod(Item.jclass, "jm_getShippingType_0", Item.jvm_getShippingType_0)

Item.jvm_getShippingCost_0 <- function(this) {
        return(this$shippingCost)
}
JR.defineMethod(Item.jclass, "jm_getShippingCost_0", Item.jvm_getShippingCost_0)

Item.jvm_getShippingAddress_0 <- function(this) {
        return(this$shippingAddress)
}
JR.defineMethod(Item.jclass, "jm_getShippingAddress_0", Item.jvm_getShippingAddress_0)

Item.jvm_getSpecial_0 <- function(this) {
        return(this$special)
}
JR.defineMethod(Item.jclass, "jm_getSpecial_0", Item.jvm_getSpecial_0)

Item.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.sendSuper(Item.jclass, this, "jm_toHashMap_0")
        JR.send(hashMap, "jm_put_2", ShippingMethodData.jstatic_GROUP(), this$group)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_TAX(), this$tax)
        JR.send(hashMap, "jm_put_2", ShippingMethodData.jstatic_NAME(), this$shippingType)
        JR.send(hashMap, "jm_put_2", ShippingMethodData.jstatic_COST(), this$shippingCost)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPEDDATE(), this$shippedDate)
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "SPECIAL"), this$special)
        return(hashMap)
}
JR.defineMethod(Item.jclass, "jm_toHashMap_0", Item.jvm_toHashMap_0)



