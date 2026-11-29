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

BasketTag.jclass <- JR.newClass("BasketTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, command = NULL, storeName = NULL, propertiesHashMap = NULL), FALSE)
BasketTag.jclinitDone <- FALSE
BasketTag.jclinit <- function() {
    if (!BasketTag.jclinitDone) {
        BasketTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasketTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasketTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    BasketTag.jfields(this)
    invisible(this)
}
BasketTag.jnew_0 <- function() { this <- JR.newObject(BasketTag.jclass); BasketTag.jinit_0(this); this }

BasketTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(BasketTag.jclass, "jm_setCommand_1", BasketTag.jvm_setCommand_1)

BasketTag.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(BasketTag.jclass, "jm_setStoreName_1", BasketTag.jvm_setStoreName_1)

BasketTag.jvm_isBasketEmpty_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BasketHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "isBasketEmpty", NULL)
            emptyBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(emptyBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isBasketEmpty()", e)
            }
            return(TRUE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketTag.jclass, "jm_isBasketEmpty_0", BasketTag.jvm_isBasketEmpty_0)

BasketTag.jvm_addItemToBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BasketRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "addItemToBasket", NULL)
            emptyBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(emptyBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add item from Basket"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "addItemToBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketTag.jclass, "jm_addItemToBasket_0", BasketTag.jvm_addItemToBasket_0)

BasketTag.jvm_removeItemFromBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BasketRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "removeItemFromBasket", NULL)
            emptyBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(emptyBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove item from Basket"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removeItemFromBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketTag.jclass, "jm_removeItemFromBasket_0", BasketTag.jvm_removeItemFromBasket_0)

BasketTag.jvm_adjustBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BasketRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            method <- JR.send(JR.className(anyType), "jm_getMethod_2", "adjustBasket", NULL)
            emptyBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(emptyBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to Adjust Basket"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "adjustBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketTag.jclass, "jm_adjustBasket_0", BasketTag.jvm_adjustBasket_0)

BasketTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(this$command)) {
                this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                JR.send(this$propertiesHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
                if (JR.compareTo(this$command, BasketData.jstatic_INSERT()) == 0) {
                    if (!JR.send(this, "jm_addItemToBasket_0")) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_println_1", "Item is not currently being sold.<p/>")
                    }
                } else if (JR.compareTo(this$command, BasketData.jstatic_DELETE()) == 0) {
                    JR.send(this, "jm_removeItemFromBasket_0")
                } else if (JR.compareTo(this$command, BasketData.jstatic_ADJUST()) == 0) {
                    JR.send(this, "jm_adjustBasket_0")
                } else if (JR.compareTo(this$command, BasketData.jstatic_ISEMPTY()) == 0) {
                    if (JR.send(this, "jm_isBasketEmpty_0")) {
                        return(this$EVAL_BODY_INCLUDE)
                    } else {
                        return(CustomTagSupport.jstatic_SKIP_BODY())
                    }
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
JR.defineMethod(BasketTag.jclass, "jm_doStartTag_0", BasketTag.jvm_doStartTag_0)



