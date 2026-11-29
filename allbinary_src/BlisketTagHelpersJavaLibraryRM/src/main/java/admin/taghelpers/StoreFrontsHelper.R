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

StoreFrontsHelper.jclass <- JR.newClass("StoreFrontsHelper", function() BasicTable.jclass, function() list(),
    list(logUtil = NULL, portion = NULL, commonPhoneStrings = NULL), FALSE)
StoreFrontsHelper.jcell_CLASS <- NULL
StoreFrontsHelper.jcell_TEXT <- NULL
StoreFrontsHelper.jclinitDone <- FALSE
StoreFrontsHelper.jclinit <- function() {
    if (!StoreFrontsHelper.jclinitDone) {
        StoreFrontsHelper.jclinitDone <<- TRUE
        StoreFrontsHelper.jcell_CLASS <<- "class"
        StoreFrontsHelper.jcell_TEXT <<- "text"
    }
    invisible(NULL)
}
StoreFrontsHelper.jstatic_CLASS <- function() { StoreFrontsHelper.jclinit(); StoreFrontsHelper.jcell_CLASS }
StoreFrontsHelper.jsetstatic_CLASS <- function(jvalue) { StoreFrontsHelper.jclinit(); StoreFrontsHelper.jcell_CLASS <<- jvalue; invisible(jvalue) }
StoreFrontsHelper.jstatic_TEXT <- function() { StoreFrontsHelper.jclinit(); StoreFrontsHelper.jcell_TEXT }
StoreFrontsHelper.jsetstatic_TEXT <- function(jvalue) { StoreFrontsHelper.jclinit(); StoreFrontsHelper.jcell_TEXT <<- jvalue; invisible(jvalue) }

StoreFrontsHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
    invisible(NULL)
}

StoreFrontsHelper.jinit_2 <- function(this, hashMap, pageContext) {
    BasicTable.jinit_0(this)
    StoreFrontsHelper.jfields(this)
        this$portion <- Portion.jnew_1(hashMap)
    invisible(this)
}
StoreFrontsHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreFrontsHelper.jclass); StoreFrontsHelper.jinit_2(this, jp1, jp2); this }

StoreFrontsHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_dropTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$commonStrings, "DROP"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop storefronts table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsHelper.jclass, "jm_drop_0", StoreFrontsHelper.jvm_drop_0)

StoreFrontsHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_createTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "create()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create new storefronts table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsHelper.jclass, "jm_create_0", StoreFrontsHelper.jvm_create_0)

StoreFrontsHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), this$portion)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "restore()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to restore backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "restore()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsHelper.jclass, "jm_restore_0", StoreFrontsHelper.jvm_restore_0)

StoreFrontsHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "backup()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to make backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsHelper.jclass, "jm_backup_0", StoreFrontsHelper.jvm_backup_0)

StoreFrontsHelper.jvm_generateSelect_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.get(CommonSeps.jm_getInstance_0(), "SPACE")
            storeNamesVector <- JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_getStoreFrontNames_0")
            storeSelect <- HtmlSelect.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(this$commonPhoneStrings, "ONE"), JR.get(StoreFrontData.jm_getInstance_0(), "SELECTSTORENAME"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(storeSelect, "jm_addAttribute_2", StoreFrontsHelper.jstatic_CLASS(), StoreFrontsHelper.jstatic_TEXT())
            size <- JR.send(storeNamesVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                storeName <- JR.send(storeNamesVector, "jm_get_1", index)
                JR.send(storeSelect, "jm_addOption_1", storeName)
                    index <- JR.i32(index + 1)
                }
            }
            success <- JR.concat(success, JR.str(storeSelect))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "generateSelect()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to generate storefronts select"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateSelect()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsHelper.jclass, "jm_generateSelect_0", StoreFrontsHelper.jvm_generateSelect_0)



