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
# package admin.taghelpers

InventoryRequestHelper.jclass <- JR.newClass("InventoryRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL, itemInterface = NULL), FALSE)
InventoryRequestHelper.jclinitDone <- FALSE
InventoryRequestHelper.jclinit <- function() {
    if (!InventoryRequestHelper.jclinitDone) {
        InventoryRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InventoryRequestHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    ModifyTable.jinit_0(this)
    InventoryRequestHelper.jfields(this)
        inventoryTag <- JR.send(propertiesHashMap, "jm_get_1", AbTagData.jstatic_PARENT())
        itemView <- JR.send(InventoryItemViewParentTagHelper.jm_getInstance_0(), "jm_getInventoryItemView_1", inventoryTag)
        this$itemInterface <- JR.send(itemView, "jm_getItemInterface_0")
    invisible(this)
}
InventoryRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InventoryRequestHelper.jclass); InventoryRequestHelper.jinit_2(this, jp1, jp2); this }

InventoryRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            dataMappingInterface <- JR.send(this, "jm_getItemInterface_0")
            values <- JR.send(dataMappingInterface, "jm_toVector_0")
            JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_insert_1", values)
            success <- "Successfully Added Product"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add item to Inventory"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryRequestHelper.jclass, "jm_insert_0", InventoryRequestHelper.jvm_insert_0)

InventoryRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            dataMappingInterface <- JR.send(this, "jm_getItemInterface_0")
            id <- JR.send(dataMappingInterface, "jm_getKey_0")
            JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_deleteWhere_2", JR.get(this$basicItemData, "ID"), id)
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Successfully Removed the item with ")
            JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "ID"))
            JR.send(stringBuffer, "jm_append_1", "=")
            JR.send(stringBuffer, "jm_append_1", id)
            JR.send(stringBuffer, "jm_append_1", " from to the Inventory table")
            success <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove item with from Inventory"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$tagStrings, "DO_START_TAG"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryRequestHelper.jclass, "jm_delete_0", InventoryRequestHelper.jvm_delete_0)

InventoryRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_delete_0")
            JR.send(this, "jm_insert_0")
            success <- "Item Successfully Updated"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed To Update Item"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryRequestHelper.jclass, "jm_update_0", InventoryRequestHelper.jvm_update_0)

InventoryRequestHelper.jvm_getItemInterface_0 <- function(this) {
        return(this$itemInterface)
}
JR.defineMethod(InventoryRequestHelper.jclass, "jm_getItemInterface_0", InventoryRequestHelper.jvm_getItemInterface_0)



