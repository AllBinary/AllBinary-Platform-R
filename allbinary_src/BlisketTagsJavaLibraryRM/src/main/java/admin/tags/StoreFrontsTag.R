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

StoreFrontsTag.jclass <- JR.newClass("StoreFrontsTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreFrontsTag.jclinitDone <- FALSE
StoreFrontsTag.jclinit <- function() {
    if (!StoreFrontsTag.jclinitDone) {
        StoreFrontsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontsTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreFrontsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    StoreFrontsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", StoreFrontsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", StoreFrontsRequestHelperFactory.jnew_0())
    invisible(this)
}
StoreFrontsTag.jnew_0 <- function() { this <- JR.newObject(StoreFrontsTag.jclass); StoreFrontsTag.jinit_0(this); this }

StoreFrontsTag.jvm_generateSelect_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "generateSelect", NULL)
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
            error <- "Failed to generate storefronts select"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateSelect()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsTag.jclass, "jm_generateSelect_0", StoreFrontsTag.jvm_generateSelect_0)

StoreFrontsTag.jvm_install_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagRequestHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "install", NULL)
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
            error <- "Failed to generate storefronts select"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateSelect()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsTag.jclass, "jm_install_0", StoreFrontsTag.jvm_install_0)

StoreFrontsTag.jvm_sendStoreCreatedEmails_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagRequestHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "sendStoreCreatedEmails", NULL)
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
            error <- "Failed to send email"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "sendStoreCreatedEmails()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsTag.jclass, "jm_sendStoreCreatedEmails_0", StoreFrontsTag.jvm_sendStoreCreatedEmails_0)

StoreFrontsTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    storeFrontData <- StoreFrontData.jm_getInstance_0()
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(storeFrontData, "SELECT")) == 0) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_generateSelect_0"))
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(storeFrontData, "INSTALL")) == 0) {
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", "current", JR.send(this, "jm_getCurrent_0"))
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", "total", JR.send(this, "jm_getTotal_0"))
                        if (JR.send(JR.send(this, "jm_getCurrent_0"), "jm_intValue_0") == JR.send(JR.send(this, "jm_getTotal_0"), "jm_intValue_0")) {
                            return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
                        }
                        JR.send(this, "jm_install_0")
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(storeFrontData, "INSTALL_COMPLETE")) == 0) {
                        JR.send(this, "jm_sendStoreCreatedEmails_0")
                    } else {
                        return(JR.sendSuper(StoreFrontsTag.jclass, this, "jm_doStartTag_0"))
                    }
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
JR.defineMethod(StoreFrontsTag.jclass, "jm_doStartTag_0", StoreFrontsTag.jvm_doStartTag_0)



