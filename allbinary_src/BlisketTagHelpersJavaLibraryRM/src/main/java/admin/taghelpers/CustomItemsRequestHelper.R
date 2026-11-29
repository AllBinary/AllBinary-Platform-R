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

CustomItemsRequestHelper.jclass <- JR.newClass("CustomItemsRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL, request = NULL, id = NULL, className = NULL, packageName = NULL, timeEntered = NULL, lastModified = NULL), FALSE)
CustomItemsRequestHelper.jclinitDone <- FALSE
CustomItemsRequestHelper.jclinit <- function() {
    if (!CustomItemsRequestHelper.jclinitDone) {
        CustomItemsRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomItemsRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomItemsRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    CustomItemsRequestHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
CustomItemsRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CustomItemsRequestHelper.jclass); CustomItemsRequestHelper.jinit_2(this, jp1, jp2); this }

CustomItemsRequestHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", JR.get(this$basicItemData, "ID"))
        this$className <- JR.send(this$request, "jm_getParameter_1", DynamicObjectData.jstatic_NAME())
        this$packageName <- JR.send(this$request, "jm_getParameter_1", CustomItemData.jstatic_PACKAGE())
        this$timeEntered <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        this$lastModified <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
}
JR.defineMethod(CustomItemsRequestHelper.jclass, "jm_getFormData_0", CustomItemsRequestHelper.jvm_getFormData_0)

CustomItemsRequestHelper.jvm_getHashMap_0 <- function(this) {
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(values, "jm_put_2", JR.get(this$basicItemData, "ID"), this$id)
        JR.send(values, "jm_put_2", DynamicObjectData.jstatic_NAME(), this$className)
        JR.send(values, "jm_put_2", CustomItemData.jstatic_PACKAGE(), this$packageName)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(values)
}
JR.defineMethod(CustomItemsRequestHelper.jclass, "jm_getHashMap_0", CustomItemsRequestHelper.jvm_getHashMap_0)

CustomItemsRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", this$id)
            JR.send(values, "jm_add_1", this$className)
            JR.send(values, "jm_add_1", this$packageName)
            JR.send(values, "jm_add_1", time)
            JR.send(values, "jm_add_1", time)
            JR.send(JR.send(CustomItemsEntityFactory.jm_getInstance_0(), "jm_getCustomItemsEntityInstance_0"), "jm_insert_1", values)
            success <- JR.concat(JR.str(JR.concat("Successfully inserted ", JR.str(this$id))), " into items table")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat(JR.str(JR.concat("Failed to insert ", JR.str(this$id))), " into items table")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "inserts()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomItemsRequestHelper.jclass, "jm_insert_0", CustomItemsRequestHelper.jvm_insert_0)

CustomItemsRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(CustomItemsEntityFactory.jm_getInstance_0(), "jm_getCustomItemsEntityInstance_0"), "jm_delete_1", this$id)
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
JR.defineMethod(CustomItemsRequestHelper.jclass, "jm_delete_0", CustomItemsRequestHelper.jvm_delete_0)

CustomItemsRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Update Pricing Successful"
            values <- JR.send(this, "jm_getHashMap_0")
            JR.send(JR.send(CustomItemsEntityFactory.jm_getInstance_0(), "jm_getCustomItemsEntityInstance_0"), "jm_update_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$id), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", success)), this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat("Failed to update: ", JR.str(this$id))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomItemsRequestHelper.jclass, "jm_update_0", CustomItemsRequestHelper.jvm_update_0)



