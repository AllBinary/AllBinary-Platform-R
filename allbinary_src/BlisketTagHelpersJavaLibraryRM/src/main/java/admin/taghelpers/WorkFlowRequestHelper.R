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

WorkFlowRequestHelper.jclass <- JR.newClass("WorkFlowRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, workFlowInterface = NULL), FALSE)
WorkFlowRequestHelper.jclinitDone <- FALSE
WorkFlowRequestHelper.jclinit <- function() {
    if (!WorkFlowRequestHelper.jclinitDone) {
        WorkFlowRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

WorkFlowRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    WorkFlowRequestHelper.jfields(this)
        this$workFlowInterface <- JR.send(NewWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, hashMap, pageContext)
    invisible(this)
}
WorkFlowRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(WorkFlowRequestHelper.jclass); WorkFlowRequestHelper.jinit_2(this, jp1, jp2); this }

WorkFlowRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_delete_2", JR.send(this$workFlowInterface, "jm_getName_0"), JR.get(stringUtil, "EMPTY_STRING"))
            success <- JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Successfully Removed the workflow with ", JR.str(JR.get(WorkFlowData.jm_getInstance_0(), "NAME")))), "= ")), JR.str(JR.send(this$workFlowInterface, "jm_getName_0")))), " from ")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            jcaught2 <- tryCatch({
                error <- JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed to remove workflow with ", JR.str(JR.get(WorkFlowData.jm_getInstance_0(), "NAME")))), "= ")), JR.str(JR.send(this$workFlowInterface, "jm_getName_0")))), " from ")
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
                }
                JR.throw(Exception.jnew_1(e))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                error <- "Failed to get data from workflowinterface to set error string"
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e2)
                }
                return(error)
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowRequestHelper.jclass, "jm_delete_0", WorkFlowRequestHelper.jvm_delete_0)

WorkFlowRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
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
JR.defineMethod(WorkFlowRequestHelper.jclass, "jm_insert_0", WorkFlowRequestHelper.jvm_insert_0)

WorkFlowRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Updated WorkFlow Successfully"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update WorkFlow"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowRequestHelper.jclass, "jm_update_0", WorkFlowRequestHelper.jvm_update_0)



