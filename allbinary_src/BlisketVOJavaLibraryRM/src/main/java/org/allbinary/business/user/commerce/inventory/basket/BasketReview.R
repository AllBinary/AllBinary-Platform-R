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

BasketReview.jclass <- JR.newClass("BasketReview", function() JObject.jclass, function() list(),
    list(items = NULL), FALSE)
BasketReview.jclinitDone <- FALSE
BasketReview.jclinit <- function() {
    if (!BasketReview.jclinitDone) {
        BasketReview.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasketReview.jfields <- function(this) {
    this$items <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

BasketReview.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasketReview.jfields(this)
    invisible(this)
}
BasketReview.jnew_0 <- function() { this <- JR.newObject(BasketReview.jclass); BasketReview.jinit_0(this); this }

BasketReview.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(BasketReview.jclass, "jm_isValid_0", BasketReview.jvm_isValid_0)

BasketReview.jvm_addItem_1 <- function(this, item) {
        JR.send(this$items, "jm_add_1", item)
}
JR.defineMethod(BasketReview.jclass, "jm_addItem_1", BasketReview.jvm_addItem_1)

BasketReview.jvm_getItems_0 <- function(this) {
        return(this$items)
}
JR.defineMethod(BasketReview.jclass, "jm_getItems_0", BasketReview.jvm_getItems_0)

BasketReview.jvm_removeItem_1 <- function(this, id) {
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            if (JR.send(JR.send(item, "jm_getId_0"), "jm_compareTo_1", id) == 0) {
                JR.send(this$items, "jm_remove_1", item)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasketReview.jclass, "jm_removeItem_1", BasketReview.jvm_removeItem_1)

BasketReview.jvm_adjustItem_2 <- function(this, id, num) {
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            if (JR.send(JR.send(item, "jm_getId_0"), "jm_compareTo_1", id) == 0) {
                JR.send(item, "jm_setNumber_1", num)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasketReview.jclass, "jm_adjustItem_2", BasketReview.jvm_adjustItem_2)

BasketReview.jvm_getTotalWeight_0 <- function(this) {
        weightFloat <- 0
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            weightFloat <- weightFloat + (JR.send(JR.send(item, "jm_getWeight_0"), "jm_floatValue_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(weightFloat))
}
JR.defineMethod(BasketReview.jclass, "jm_getTotalWeight_0", BasketReview.jvm_getTotalWeight_0)

BasketReview.jvm_getNumberOfItems_0 <- function(this) {
        return(JR.send(this$items, "jm_size_0"))
}
JR.defineMethod(BasketReview.jclass, "jm_getNumberOfItems_0", BasketReview.jvm_getNumberOfItems_0)

BasketReview.jvm_getIds_0 <- function(this) {
        idSet <- HashSet.jnew_0()
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            JR.send(idSet, "jm_add_1", JR.send(item, "jm_getId_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(idSet)
}
JR.defineMethod(BasketReview.jclass, "jm_getIds_0", BasketReview.jvm_getIds_0)

BasketReview.jvm_getNumberOf_1 <- function(this, id) {
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            if (JR.send(JR.send(item, "jm_getId_0"), "jm_compareTo_1", id) == 0) {
                return(JR.send(item, "jm_getNumber_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(0)
}
JR.defineMethod(BasketReview.jclass, "jm_getNumberOf_1", BasketReview.jvm_getNumberOf_1)

BasketReview.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", BasketData.jstatic_BASKET())
        itemArray <- JR.send(this$items, "jm_toArray_0")
        size <- JR.alength(itemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.aget(itemArray, index)
            JR.send(node, "jm_appendChild_1", JR.send(ItemView.jnew_2(item, BasicArrayListD.jnew_0()), "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(BasketReview.jclass, "jm_toXmlNode_1", BasketReview.jvm_toXmlNode_1)



