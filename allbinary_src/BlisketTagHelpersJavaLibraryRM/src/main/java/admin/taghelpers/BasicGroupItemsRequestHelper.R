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

BasicGroupItemsRequestHelper.jclass <- JR.newClass("BasicGroupItemsRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL, request = NULL, id = NULL, itemOne = NULL, itemTwo = NULL, itemThree = NULL, itemFour = NULL, itemFive = NULL, itemSix = NULL, itemSeven = NULL, itemEight = NULL, itemNine = NULL, itemTen = NULL, timeEntered = NULL, lastModified = NULL), FALSE)
BasicGroupItemsRequestHelper.jclinitDone <- FALSE
BasicGroupItemsRequestHelper.jclinit <- function() {
    if (!BasicGroupItemsRequestHelper.jclinitDone) {
        BasicGroupItemsRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGroupItemsRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGroupItemsRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    BasicGroupItemsRequestHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
BasicGroupItemsRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicGroupItemsRequestHelper.jclass); BasicGroupItemsRequestHelper.jinit_2(this, jp1, jp2); this }

BasicGroupItemsRequestHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", JR.get(this$basicItemData, "ID"))
        this$itemOne <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_ONE())
        this$itemTwo <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_TWO())
        this$itemThree <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_THREE())
        this$itemFour <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_FOUR())
        this$itemFive <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_FIVE())
        this$itemSix <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_SIX())
        this$itemSeven <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_SEVEN())
        this$itemEight <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_EIGHT())
        this$itemNine <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_NINE())
        this$itemTen <- JR.send(this$request, "jm_getParameter_1", BasicGroupItemData.jstatic_ITEM_TEN())
        this$timeEntered <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        this$lastModified <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
}
JR.defineMethod(BasicGroupItemsRequestHelper.jclass, "jm_getFormData_0", BasicGroupItemsRequestHelper.jvm_getFormData_0)

BasicGroupItemsRequestHelper.jvm_getHashMap_0 <- function(this) {
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(values, "jm_put_2", JR.get(this$basicItemData, "ID"), this$id)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_ONE(), this$itemOne)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_TWO(), this$itemTwo)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_THREE(), this$itemThree)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_FOUR(), this$itemFour)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_FIVE(), this$itemFive)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_SIX(), this$itemSix)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_SEVEN(), this$itemSeven)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_EIGHT(), this$itemEight)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_NINE(), this$itemNine)
        JR.send(values, "jm_put_2", BasicGroupItemData.jstatic_ITEM_TEN(), this$itemTen)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(values)
}
JR.defineMethod(BasicGroupItemsRequestHelper.jclass, "jm_getHashMap_0", BasicGroupItemsRequestHelper.jvm_getHashMap_0)

BasicGroupItemsRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", this$id)
            JR.send(values, "jm_add_1", this$itemOne)
            JR.send(values, "jm_add_1", this$itemTwo)
            JR.send(values, "jm_add_1", this$itemThree)
            JR.send(values, "jm_add_1", this$itemFour)
            JR.send(values, "jm_add_1", this$itemFive)
            JR.send(values, "jm_add_1", this$itemSix)
            JR.send(values, "jm_add_1", this$itemSeven)
            JR.send(values, "jm_add_1", this$itemEight)
            JR.send(values, "jm_add_1", this$itemNine)
            JR.send(values, "jm_add_1", this$itemTen)
            JR.send(values, "jm_add_1", time)
            JR.send(values, "jm_add_1", time)
            JR.send(JR.send(BasicGroupItemsEntityFactory.jm_getInstance_0(), "jm_getBasicGroupItemsEntityInstance_0"), "jm_insert_1", values)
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
JR.defineMethod(BasicGroupItemsRequestHelper.jclass, "jm_insert_0", BasicGroupItemsRequestHelper.jvm_insert_0)

BasicGroupItemsRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(BasicGroupItemsEntityFactory.jm_getInstance_0(), "jm_getBasicGroupItemsEntityInstance_0"), "jm_delete_1", this$id)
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
JR.defineMethod(BasicGroupItemsRequestHelper.jclass, "jm_delete_0", BasicGroupItemsRequestHelper.jvm_delete_0)

BasicGroupItemsRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Update Pricing Successful"
            values <- JR.send(this, "jm_getHashMap_0")
            JR.send(JR.send(BasicGroupItemsEntityFactory.jm_getInstance_0(), "jm_getBasicGroupItemsEntityInstance_0"), "jm_update_1", values)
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
JR.defineMethod(BasicGroupItemsRequestHelper.jclass, "jm_update_0", BasicGroupItemsRequestHelper.jvm_update_0)



