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

ShippingTag.jclass <- JR.newClass("ShippingTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, command = NULL, storeName = NULL, propertiesHashMap = NULL), FALSE)
ShippingTag.jclinitDone <- FALSE
ShippingTag.jclinit <- function() {
    if (!ShippingTag.jclinitDone) {
        ShippingTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    ShippingTag.jfields(this)
    invisible(this)
}
ShippingTag.jnew_0 <- function() { this <- JR.newObject(ShippingTag.jclass); ShippingTag.jinit_0(this); this }

ShippingTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(ShippingTag.jclass, "jm_setCommand_1", ShippingTag.jvm_setCommand_1)

ShippingTag.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(ShippingTag.jclass, "jm_setStoreName_1", ShippingTag.jvm_setStoreName_1)

ShippingTag.jvm_setShippingType_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(ShippingHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "setShippingType", NULL)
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
            error <- "Failed to view Shipping Type"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setShippingType()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingTag.jclass, "jm_setShippingType_0", ShippingTag.jvm_setShippingType_0)

ShippingTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(this$command)) {
                this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                JR.send(this$propertiesHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
                if (JR.compareTo(this$command, GLOBALS2.jstatic_SETSHIPPINGTYPE()) == 0) {
                    JR.send(this, "jm_setShippingType_0")
                }
            }
            return(CustomTagSupport.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingTag.jclass, "jm_doStartTag_0", ShippingTag.jvm_doStartTag_0)



