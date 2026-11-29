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

UserHelper.jclass <- JR.newClass("UserHelper", function() Table.jclass, function() list(),
    list(logUtil = NULL, hashMap = NULL, pageContext = NULL, request = NULL, path = NULL, portion = NULL), FALSE)
UserHelper.jclinitDone <- FALSE
UserHelper.jclinit <- function() {
    if (!UserHelper.jclinitDone) {
        UserHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserHelper.jinit_2 <- function(this, hashMap, pageContext) {
    Table.jinit_0(this)
    UserHelper.jfields(this)
        this$hashMap <- hashMap
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$path <- JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")))
        this$portion <- Portion.jnew_1(hashMap)
    invisible(this)
}
UserHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UserHelper.jclass); UserHelper.jinit_2(this, jp1, jp2); this }

UserHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            requestHashMap <- JR.send(RequestParams.jnew_1(this$request), "jm_toHashMap_0")
            userName <- UserName.jnew_1(requestHashMap)
            JR.send(UserEntityFactory.jm_getInstance_0(), "jm_deleteWhere_2", UserData.jstatic_USERNAME(), JR.send(userName, "jm_get_0"))
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Successfully Removed the user with ")
            JR.send(stringBuffer, "jm_append_1", UserData.jstatic_USERNAME())
            JR.send(stringBuffer, "jm_append_1", "=")
            JR.send(stringBuffer, "jm_append_1", JR.send(userName, "jm_get_0"))
            JR.send(stringBuffer, "jm_append_1", " from to the user table")
            success <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat(JR.str(JR.concat("Failed to remove user with ", JR.str(UserData.jstatic_USERNAME()))), " from User table")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_delete_0", UserHelper.jvm_delete_0)

UserHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            userInterface <- NewUserFactory.jm_getInstance_2(this$request, this$hashMap)
            enable <- JR.send(this$hashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE"))
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", enable)) {
                JR.send(userInterface, "jm_setEnable_1", enable)
            }
            values <- JR.send(userInterface, "jm_toVector_0")
            JR.send(UserEntityFactory.jm_getInstance_0(), "jm_insert_1", values)
            success <- "New User Successfully added to the Users Table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "add()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add User"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "add()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_insert_0", UserHelper.jvm_insert_0)

UserHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            user <- NewUserFactory.jm_getInstance_2(this$request, this$hashMap)
            values <- JR.send(user, "jm_toHashMap_0")
            JR.send(UserEntityFactory.jm_getInstance_0(), "jm_update_2", JR.send(user, "jm_getUserName_0"), values)
            success <- "New User Successfully added to the Users Table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add User"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_update_0", UserHelper.jvm_update_0)

UserHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_dropTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$commonStrings, "DROP"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop user table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_drop_0", UserHelper.jvm_drop_0)

UserHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_createTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "create()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create user table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_create_0", UserHelper.jvm_create_0)

UserHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", UserEntityFactory.jm_getInstance_0(), this$portion)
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
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "restore()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_restore_0", UserHelper.jvm_restore_0)

UserHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", UserEntityFactory.jm_getInstance_0())
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "backup()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to make backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserHelper.jclass, "jm_backup_0", UserHelper.jvm_backup_0)



