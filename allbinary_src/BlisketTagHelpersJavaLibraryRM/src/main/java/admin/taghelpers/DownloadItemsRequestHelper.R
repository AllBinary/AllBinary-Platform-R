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

DownloadItemsRequestHelper.jclass <- JR.newClass("DownloadItemsRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, downloadableItem = NULL), FALSE)
DownloadItemsRequestHelper.jclinitDone <- FALSE
DownloadItemsRequestHelper.jclinit <- function() {
    if (!DownloadItemsRequestHelper.jclinitDone) {
        DownloadItemsRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadItemsRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DownloadItemsRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    DownloadItemsRequestHelper.jfields(this)
        inventoryTag <- JR.send(hashMap, "jm_get_1", AbTagData.jstatic_PARENT())
        inventoryItemViewParentTagHelper <- InventoryItemViewParentTagHelper.jm_getInstance_0()
        downloadableInventoryItemView <- JR.send(inventoryItemViewParentTagHelper, "jm_getDownloadableInventoryItemView_1", inventoryTag)
        this$downloadableItem <- JR.send(downloadableInventoryItemView, "jm_getDownloadableItem_0")
    invisible(this)
}
DownloadItemsRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DownloadItemsRequestHelper.jclass); DownloadItemsRequestHelper.jinit_2(this, jp1, jp2); this }

DownloadItemsRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            vector <- JR.send(this$downloadableItem, "jm_toVector_0")
            JR.send(JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0"), "jm_insert_1", vector)
            success <- JR.concat(JR.str(JR.concat("Successfully inserted ", JR.str(JR.send(this$downloadableItem, "jm_getId_0")))), " into downloaditems table")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat(JR.str(JR.concat("Failed to insert ", JR.str(JR.send(this$downloadableItem, "jm_getId_0")))), " into downloaditems table")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "inserts()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadItemsRequestHelper.jclass, "jm_insert_0", DownloadItemsRequestHelper.jvm_insert_0)

DownloadItemsRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0"), "jm_delete_1", JR.send(this$downloadableItem, "jm_getId_0"))
            success <- "Successfully deleted"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to delete"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadItemsRequestHelper.jclass, "jm_delete_0", DownloadItemsRequestHelper.jvm_delete_0)

DownloadItemsRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Update Successful"
            values <- JR.send(this$downloadableItem, "jm_toHashMap_0")
            JR.send(JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0"), "jm_update_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.send(this$downloadableItem, "jm_getId_0")), JR.str(JR.get(CommonSeps.jm_getInstance_0(), "SPACE")))), JR.str(success)), this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat("Failed to update: ", JR.str(JR.send(this$downloadableItem, "jm_getId_0")))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadItemsRequestHelper.jclass, "jm_update_0", DownloadItemsRequestHelper.jvm_update_0)



