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
# package admin.tags

BasicTextEmailTag.jclass <- JR.newClass("BasicTextEmailTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, subject = NULL, body = NULL), FALSE)
BasicTextEmailTag.jclinitDone <- FALSE
BasicTextEmailTag.jclinit <- function() {
    if (!BasicTextEmailTag.jclinitDone) {
        BasicTextEmailTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTextEmailTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTextEmailTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    BasicTextEmailTag.jfields(this)
    invisible(this)
}
BasicTextEmailTag.jnew_0 <- function() { this <- JR.newObject(BasicTextEmailTag.jclass); BasicTextEmailTag.jinit_0(this); this }

BasicTextEmailTag.jvm_setSubject_1 <- function(this, value) {
        this$subject <- value
}
JR.defineMethod(BasicTextEmailTag.jclass, "jm_setSubject_1", BasicTextEmailTag.jvm_setSubject_1)

BasicTextEmailTag.jvm_setBody_1 <- function(this, value) {
        this$body <- value
}
JR.defineMethod(BasicTextEmailTag.jclass, "jm_setBody_1", BasicTextEmailTag.jvm_setBody_1)

BasicTextEmailTag.jvm_send_0 <- function(this) {
        jcaught1 <- tryCatch({
            propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(propertiesHashMap, "jm_put_2", "Subject", this$subject)
            JR.send(propertiesHashMap, "jm_put_2", "Body", this$body)
            anyType <- JR.send(BasicTextEmailHelperFactory.jnew_0(), "jm_getInstance_2", propertiesHashMap, this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "send", NULL)
            JR.send(method, "jm_invoke_2", anyType, NULL)
            return("Email Sent")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to Send Email."
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "send()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicTextEmailTag.jclass, "jm_send_0", BasicTextEmailTag.jvm_send_0)

BasicTextEmailTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_send_0"))
            return(CustomTagSupport.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicTextEmailTag.jclass, "jm_doStartTag_0", BasicTextEmailTag.jvm_doStartTag_0)



