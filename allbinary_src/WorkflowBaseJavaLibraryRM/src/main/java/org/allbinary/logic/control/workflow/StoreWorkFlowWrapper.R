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

StoreWorkFlowWrapper.jclass <- JR.newClass("StoreWorkFlowWrapper", function() WorkFlowWrapper.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreWorkFlowWrapper.jclinitDone <- FALSE
StoreWorkFlowWrapper.jclinit <- function() {
    if (!StoreWorkFlowWrapper.jclinitDone) {
        StoreWorkFlowWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreWorkFlowWrapper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreWorkFlowWrapper.jinit_1 <- function(this, anyType) {
        WorkFlowWrapper.jinit_1(this, anyType)
        StoreWorkFlowWrapper.jfields(this)
    invisible(this)
}
StoreWorkFlowWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(StoreWorkFlowWrapper.jclass); StoreWorkFlowWrapper.jinit_1(this, jp1); this }

StoreWorkFlowWrapper.jvm_getStoreName_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(JR.send(this, "jm_getWorkFlowObject_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", "getStoreName", NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getWorkFlowObject_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Reflection Exception"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getStoreName()", e)
            }
            JR.throw(Exception.jnew_1(error))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreWorkFlowWrapper.jclass, "jm_getStoreName_0", StoreWorkFlowWrapper.jvm_getStoreName_0)



