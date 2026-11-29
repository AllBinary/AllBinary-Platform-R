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
# package org.allbinary.business.user.commerce.inventory.basket

Basket.jclass <- JR.newClass("Basket", function() JObject.jclass, function() list(BasketInterface.jclass, Serializable.jclass),
    list(items = NULL), FALSE)
Basket.jclinitDone <- FALSE
Basket.jclinit <- function() {
    if (!Basket.jclinitDone) {
        Basket.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Basket.jfields <- function(this) {
    this$items <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(NULL)
}

Basket.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Basket.jfields(this)
    invisible(this)
}
Basket.jnew_0 <- function() { this <- JR.newObject(Basket.jclass); Basket.jinit_0(this); this }

Basket.jvm_addItem_2 <- function(this, id, num) {
        if (JR.send(this$items, "jm_containsKey_1", id)) {
            oldNumStr <- JR.newString(JR.send(this$items, "jm_get_1", id))
            oldNumInt <- Integer.jm_valueOf_1(oldNumStr)
            numInt <- Integer.jm_valueOf_1(num)
            newNumInt <- JR.i32(JR.send(oldNumInt, "jm_intValue_0") + JR.send(numInt, "jm_intValue_0"))
            JR.send(this$items, "jm_put_2", id, JR.toString(newNumInt))
        } else {
            JR.send(this$items, "jm_put_2", id, num)
        }
}
JR.defineMethod(Basket.jclass, "jm_addItem_2", Basket.jvm_addItem_2)

Basket.jvm_removeItem_1 <- function(this, id) {
        JR.send(this$items, "jm_remove_1", id)
}
JR.defineMethod(Basket.jclass, "jm_removeItem_1", Basket.jvm_removeItem_1)

Basket.jvm_adjustItem_2 <- function(this, id, num) {
        if (JR.send(Integer.jm_valueOf_1(num), "jm_intValue_0") > 0) {
            JR.send(this$items, "jm_put_2", id, num)
        } else {
            JR.send(this$items, "jm_remove_1", id)
        }
}
JR.defineMethod(Basket.jclass, "jm_adjustItem_2", Basket.jvm_adjustItem_2)

Basket.jvm_getTotalWeight_0 <- function(this) {
        itemsAndNumberInBasket <- JR.send(this, "jm_getItems_0")
        totalWeight <- Money.jnew_0()
        if (JR.send(itemsAndNumberInBasket, "jm_size_0") > 0) {
            items <- JR.send(itemsAndNumberInBasket, "jm_keySet_0")
            product <- NULL
            weightFloat <- NULL
            itemArray <- JR.send(items, "jm_toArray_0")
            size <- JR.alength(itemArray)
            {
                index <- 0
                while (index < size) {
                product <- JR.newString(JR.aget(itemArray, index))
                weightFloat <- JR.send(InventoryEntity.jnew_0(), "jm_getWeight_1", product)
                weightFloat <- JR.send(JR.send(this, "jm_getNumberOf_1", product), "jm_floatValue_0") * JR.send(weightFloat, "jm_floatValue_0")
                JR.send(totalWeight, "jm_add_1", JR.toString(weightFloat))
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(JR.toString(totalWeight))
}
JR.defineMethod(Basket.jclass, "jm_getTotalWeight_0", Basket.jvm_getTotalWeight_0)

Basket.jvm_getNumberOfItems_0 <- function(this) {
        return(JR.send(this$items, "jm_size_0"))
}
JR.defineMethod(Basket.jclass, "jm_getNumberOfItems_0", Basket.jvm_getNumberOfItems_0)

Basket.jvm_getIds_0 <- function(this) {
        set <- JR.send(this$items, "jm_keySet_0")
        return(set)
}
JR.defineMethod(Basket.jclass, "jm_getIds_0", Basket.jvm_getIds_0)

Basket.jvm_getItems_0 <- function(this) {
        return(this$items)
}
JR.defineMethod(Basket.jclass, "jm_getItems_0", Basket.jvm_getItems_0)

Basket.jvm_getNumberOf_1 <- function(this, product) {
        numStr <- JR.send(this$items, "jm_get_1", product)
        return(Integer.jm_valueOf_1(numStr))
}
JR.defineMethod(Basket.jclass, "jm_getNumberOf_1", Basket.jvm_getNumberOf_1)

Basket.jvm_getSubTotal_0 <- function(this) {
        itemsAndNumberInBasket <- JR.send(this, "jm_getItems_0")
        subTotal <- Money.jnew_0()
        if (JR.send(itemsAndNumberInBasket, "jm_size_0") > 0) {
            items <- JR.send(itemsAndNumberInBasket, "jm_keySet_0")
            inventoryEntityFactory <- InventoryEntityFactory.jm_getInstance_0()
            inventoryEntity <- JR.send(inventoryEntityFactory, "jm_getInventoryEntityInstance_0")
            itemArray <- JR.send(items, "jm_toArray_0")
            size <- JR.alength(itemArray)
            {
                index <- 0
                while (index < size) {
                product <- JR.newString(JR.aget(itemArray, index))
                itemInterface <- JR.send(inventoryEntity, "jm_getItem_1", product)
                productTotal <- JR.send(itemInterface, "jm_getPrice_0")
                JR.send(productTotal, "jm_multiply_1", JR.send(JR.send(this, "jm_getNumberOf_1", product), "jm_intValue_0"))
                JR.send(subTotal, "jm_add_1", JR.toString(productTotal))
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(subTotal)
}
JR.defineMethod(Basket.jclass, "jm_getSubTotal_0", Basket.jvm_getSubTotal_0)



