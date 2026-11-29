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
# package views.generic.inventory

InventoryColumnUtil.jclass <- JR.newClass("InventoryColumnUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL), FALSE)
InventoryColumnUtil.jcell_instance <- NULL
InventoryColumnUtil.jclinitDone <- FALSE
InventoryColumnUtil.jclinit <- function() {
    if (!InventoryColumnUtil.jclinitDone) {
        InventoryColumnUtil.jclinitDone <<- TRUE
        InventoryColumnUtil.jcell_instance <<- InventoryColumnUtil.jnew_0()
    }
    invisible(NULL)
}
InventoryColumnUtil.jstatic_instance <- function() { InventoryColumnUtil.jclinit(); InventoryColumnUtil.jcell_instance }
InventoryColumnUtil.jsetstatic_instance <- function(jvalue) { InventoryColumnUtil.jclinit(); InventoryColumnUtil.jcell_instance <<- jvalue; invisible(jvalue) }

InventoryColumnUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
}
InventoryColumnUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryColumnUtil.jfields(this)
    invisible(this)
}
InventoryColumnUtil.jnew_0 <- function() { this <- JR.newObject(InventoryColumnUtil.jclass); InventoryColumnUtil.jinit_0(this); this }

InventoryColumnUtil.jm_getInstance_0 <- function() {
        return(InventoryColumnUtil.jstatic_instance())
}

InventoryColumnUtil.jvm_getColumnWhereLike_3 <- function(this, inventoryEntity, category, column) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Start Category: ", JR.str(category)), this, "getKeywords")
        keywords <- BasicArrayListD.jnew_0()
        vectorOfHashMaps <- JR.send(inventoryEntity, "jm_getAllRows_0")
        size <- JR.send(vectorOfHashMaps, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(vectorOfHashMaps, "jm_get_1", index)
            categoryName <- JR.send(hashMap, "jm_get_1", JR.get(this$basicItemData, "CATEGORY"))
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", categoryName) && JR.startsWith(categoryName, category)) {
                JR.send(keywords, "jm_add_1", JR.send(hashMap, "jm_get_1", column))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(keywords)
}
JR.defineMethod(InventoryColumnUtil.jclass, "jm_getColumnWhereLike_3", InventoryColumnUtil.jvm_getColumnWhereLike_3)



