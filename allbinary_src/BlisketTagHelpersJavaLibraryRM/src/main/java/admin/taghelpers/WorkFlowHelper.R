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

WorkFlowHelper.jclass <- JR.newClass("WorkFlowHelper", function() BasicTable.jclass, function() list(),
    list(logUtil = NULL, hashMap = NULL, pageContext = NULL, portion = NULL), FALSE)
WorkFlowHelper.jclinitDone <- FALSE
WorkFlowHelper.jclinit <- function() {
    if (!WorkFlowHelper.jclinitDone) {
        WorkFlowHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

WorkFlowHelper.jinit_2 <- function(this, hashMap, pageContext) {
    BasicTable.jinit_0(this)
    WorkFlowHelper.jfields(this)
        this$hashMap <- hashMap
        this$pageContext <- pageContext
        this$portion <- Portion.jnew_1(hashMap)
    invisible(this)
}
WorkFlowHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(WorkFlowHelper.jclass); WorkFlowHelper.jinit_2(this, jp1, jp2); this }

WorkFlowHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_dropTable_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop view info table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowHelper.jclass, "jm_drop_0", WorkFlowHelper.jvm_drop_0)

WorkFlowHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_createTable_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create workflow table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowHelper.jclass, "jm_create_0", WorkFlowHelper.jvm_create_0)

WorkFlowHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), this$portion)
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
JR.defineMethod(WorkFlowHelper.jclass, "jm_restore_0", WorkFlowHelper.jvm_restore_0)

WorkFlowHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"))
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
JR.defineMethod(WorkFlowHelper.jclass, "jm_backup_0", WorkFlowHelper.jvm_backup_0)



