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
# package tags

#and hidden field removal
StoreWorkFlowTag.jclass <- JR.newClass("StoreWorkFlowTag", function() HelperTag.jclass, function() list(),
    list(logUtil = NULL, viewName = NULL, viewFile = NULL), FALSE)
StoreWorkFlowTag.jclinitDone <- FALSE
StoreWorkFlowTag.jclinit <- function() {
    if (!StoreWorkFlowTag.jclinitDone) {
        StoreWorkFlowTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreWorkFlowTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreWorkFlowTag.jinit_0 <- function(this) {
        HelperTag.jinit_1(this, StoreTagWorkFlowHelperFactory.jnew_0())
        StoreWorkFlowTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
StoreWorkFlowTag.jnew_0 <- function() { this <- JR.newObject(StoreWorkFlowTag.jclass); StoreWorkFlowTag.jinit_0(this); this }

StoreWorkFlowTag.jvm_setName_1 <- function(this, value) {
        this$viewName <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), this$viewName)
}
JR.defineMethod(StoreWorkFlowTag.jclass, "jm_setName_1", StoreWorkFlowTag.jvm_setName_1)

StoreWorkFlowTag.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
            }
            helperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "PROCESS"), NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(JR.send(result, "jm_intValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreWorkFlowTag.jclass, "jm_process_0", StoreWorkFlowTag.jvm_process_0)

StoreWorkFlowTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            JR.send(this, "jm_setHelper_0")
            return(JR.send(this, "jm_process_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(HelperTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(HelperTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreWorkFlowTag.jclass, "jm_doStartTag_0", StoreWorkFlowTag.jvm_doStartTag_0)



