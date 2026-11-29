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

AdminConfigurationRequestHelper.jclass <- JR.newClass("AdminConfigurationRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, request = NULL), FALSE)
AdminConfigurationRequestHelper.jclinitDone <- FALSE
AdminConfigurationRequestHelper.jclinit <- function() {
    if (!AdminConfigurationRequestHelper.jclinitDone) {
        AdminConfigurationRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminConfigurationRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AdminConfigurationRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    AdminConfigurationRequestHelper.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$request <- JR.send(pageContext, "jm_getRequest_0")
    invisible(this)
}
AdminConfigurationRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AdminConfigurationRequestHelper.jclass); AdminConfigurationRequestHelper.jinit_2(this, jp1, jp2); this }

AdminConfigurationRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "insert()")
            }
            success <- "Successfully inserted AdminConfiguration"
            adminConfigurationInterface <- AdminConfiguration.jnew_1(this$request)
            JR.send(adminConfigurationInterface, "jm_write_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to created AdminConfiguration"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AdminConfigurationRequestHelper.jclass, "jm_insert_0", AdminConfigurationRequestHelper.jvm_insert_0)

AdminConfigurationRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully deleted AdminConfiguration"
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
JR.defineMethod(AdminConfigurationRequestHelper.jclass, "jm_delete_0", AdminConfigurationRequestHelper.jvm_delete_0)

AdminConfigurationRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Updated AdminConfiguration Successful"
            adminConfigurationInterface <- AdminConfiguration.jnew_1(this$request)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AdminConfigurationRequestHelper.jclass, "jm_update_0", AdminConfigurationRequestHelper.jvm_update_0)



