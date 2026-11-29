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
# package org.allbinary.logic.control.workflow

WorkFlowWrapper.jclass <- JR.newClass("WorkFlowWrapper", function() JObject.jclass, function() list(WorkFlowInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, anyType = NULL), FALSE)
WorkFlowWrapper.jclinitDone <- FALSE
WorkFlowWrapper.jclinit <- function() {
    if (!WorkFlowWrapper.jclinitDone) {
        WorkFlowWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowWrapper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

WorkFlowWrapper.jinit_1 <- function(this, anyType) {
    JObject.jinit_0(this)
    WorkFlowWrapper.jfields(this)
        this$anyType <- anyType
    invisible(this)
}
WorkFlowWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(WorkFlowWrapper.jclass); WorkFlowWrapper.jinit_1(this, jp1); this }

WorkFlowWrapper.jvm_getWorkFlowObject_0 <- function(this) {
        return(this$anyType)
}
JR.defineMethod(WorkFlowWrapper.jclass, "jm_getWorkFlowObject_0", WorkFlowWrapper.jvm_getWorkFlowObject_0)

WorkFlowWrapper.jvm_getName_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "getName", NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Reflection Exception"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getName()", e)
            }
            JR.throw(Exception.jnew_1(error))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowWrapper.jclass, "jm_getName_0", WorkFlowWrapper.jvm_getName_0)

WorkFlowWrapper.jvm_getStoreName_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "getStoreName", NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Reflection Exception"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getStoreName()", e)
            }
            JR.throw(Exception.jnew_1(error))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowWrapper.jclass, "jm_getStoreName_0", WorkFlowWrapper.jvm_getStoreName_0)

WorkFlowWrapper.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "PROCESS"), NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Reflection Exception"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            JR.throw(Exception.jnew_1(error))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowWrapper.jclass, "jm_process_0", WorkFlowWrapper.jvm_process_0)



