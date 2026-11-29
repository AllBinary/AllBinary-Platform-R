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

BasicItemView.jclass <- JR.newClass("BasicItemView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, basicItemData = NULL, itemInterface = NULL, vector = NULL), FALSE)
BasicItemView.jclinitDone <- FALSE
BasicItemView.jclinit <- function() {
    if (!BasicItemView.jclinitDone) {
        BasicItemView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicItemView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicItemView.jinit_2 <- function(this, itemInterface, vector) {
    JObject.jinit_0(this)
    BasicItemView.jfields(this)
        this$itemInterface <- itemInterface
        this$vector <- vector
    invisible(this)
}
BasicItemView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicItemView.jclass); BasicItemView.jinit_2(this, jp1, jp2); this }

BasicItemView.jvm_toXmlNode_1 <- function(this, document) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toXmlNode")
        }
        hashMap <- JR.send(this$itemInterface, "jm_toHashMap_0")
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "IMAGE"), EMPTY_STRING)
        stringUtil <- StringUtil.jm_getInstance_0()
        keySet <- JR.send(hashMap, "jm_keySet_0")
        node <- JR.send(document, "jm_createElement_1", JR.get(this$basicItemData, "ITEM"))
        nameArray <- JR.send(keySet, "jm_toArray_0")
        size2 <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size2) {
            name <- JR.aget(nameArray, index)
            value <- JR.send(hashMap, "jm_get_1", name)
            value <- JR.send(stringUtil, "jm_getNonNull_1", value)
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                index <- JR.i32(index + 1)
            }
        }
        totalNode <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(this$basicItemData, "TOTAL"), JR.toString(JR.send(this$itemInterface, "jm_getTotal_0")))
        JR.send(node, "jm_appendChild_1", totalNode)
        size <- JR.send(this$vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            domNodeInterface <- JR.send(this$vector, "jm_get_1", index)
            customNode <- JR.send(domNodeInterface, "jm_toXmlNode_1", document)
            JR.send(node, "jm_appendChild_1", customNode)
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(BasicItemView.jclass, "jm_toXmlNode_1", BasicItemView.jvm_toXmlNode_1)

BasicItemView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(BasicItemView.jclass, "jm_toXmlDoc_0", BasicItemView.jvm_toXmlDoc_0)

BasicItemView.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(BasicItemView.jclass, "jm_view_0", BasicItemView.jvm_view_0)



