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

ItemView.jclass <- JR.newClass("ItemView", function() JObject.jclass, function() list(),
    list(itemInterface = NULL, vector = NULL), FALSE)
ItemView.jclinitDone <- FALSE
ItemView.jclinit <- function() {
    if (!ItemView.jclinitDone) {
        ItemView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ItemView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ItemView.jinit_2 <- function(this, itemInterface, vector) {
    JObject.jinit_0(this)
    ItemView.jfields(this)
        this$itemInterface <- itemInterface
        this$vector <- vector
    invisible(this)
}
ItemView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ItemView.jclass); ItemView.jinit_2(this, jp1, jp2); this }

ItemView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$itemInterface, "jm_toHashMap_0")
        keySet <- JR.send(hashMap, "jm_keySet_0")
        node <- JR.send(document, "jm_createElement_1", ItemData.jstatic_ITEM())
        basicItemView <- BasicItemView.jnew_2(this$itemInterface, this$vector)
        JR.send(node, "jm_appendChild_1", JR.send(basicItemView, "jm_toXmlNode_1", document))
        stringUtil <- StringUtil.jm_getInstance_0()
        nameArray <- JR.send(keySet, "jm_toArray_0")
        size <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size) {
            name <- JR.aget(nameArray, index)
            value <- JR.send(hashMap, "jm_get_1", name)
            value <- JR.send(stringUtil, "jm_getNonNull_1", value)
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                index <- JR.i32(index + 1)
            }
        }
        shippingAddressNode <- JR.send(document, "jm_createElement_1", StreetAddressData.jstatic_NAME())
        JR.send(shippingAddressNode, "jm_appendChild_1", JR.send(JR.send(this$itemInterface, "jm_getShippingAddress_0"), "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(ItemView.jclass, "jm_toXmlNode_1", ItemView.jvm_toXmlNode_1)



