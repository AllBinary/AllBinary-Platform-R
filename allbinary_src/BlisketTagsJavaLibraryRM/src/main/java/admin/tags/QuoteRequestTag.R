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

QuoteRequestTag.jclass <- JR.newClass("QuoteRequestTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, storeName = NULL), FALSE)
QuoteRequestTag.jclinitDone <- FALSE
QuoteRequestTag.jclinit <- function() {
    if (!QuoteRequestTag.jclinitDone) {
        QuoteRequestTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteRequestTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

QuoteRequestTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    QuoteRequestTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", QuoteHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", QuoteRequestHelperFactory.jnew_0())
    invisible(this)
}
QuoteRequestTag.jnew_0 <- function() { this <- JR.newObject(QuoteRequestTag.jclass); QuoteRequestTag.jinit_0(this); this }

QuoteRequestTag.jvm_setStoreName_1 <- function(this, storeName) {
        this$storeName <- storeName
}
JR.defineMethod(QuoteRequestTag.jclass, "jm_setStoreName_1", QuoteRequestTag.jvm_setStoreName_1)

QuoteRequestTag.jvm_email_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(QuoteHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "email", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to send QuoteRequest emails"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "sendEmail()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestTag.jclass, "jm_email_0", QuoteRequestTag.jvm_email_0)

QuoteRequestTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", "EMAIL") == 0) {
                    JR.send(this, "jm_email_0")
                    return(this$EVAL_BODY_INCLUDE)
                } else {
                    return(JR.sendSuper(QuoteRequestTag.jclass, this, "jm_doStartTag_0"))
                }
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestTag.jclass, "jm_doStartTag_0", QuoteRequestTag.jvm_doStartTag_0)



