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

BasketRequestHelper.jclass <- JR.newClass("BasketRequestHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL, weblisketSession = NULL, storeFrontInterface = NULL, propertiesHashMap = NULL, pageContext = NULL, request = NULL, id = NULL, num = NULL, MAX = 0), FALSE)
BasketRequestHelper.jclinitDone <- FALSE
BasketRequestHelper.jclinit <- function() {
    if (!BasketRequestHelper.jclinitDone) {
        BasketRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasketRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$MAX <- 200
    invisible(NULL)
}

BasketRequestHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    TagHelper.jinit_0(this)
    BasketRequestHelper.jfields(this)
        this$propertiesHashMap <- propertiesHashMap
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        storeName <- JR.send(propertiesHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        } else {
            this$storeFrontInterface <- StoreFront.jnew_0()
        }
        this$weblisketSession <- WeblisketSession.jnew_2(propertiesHashMap, pageContext)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
BasketRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasketRequestHelper.jclass); BasketRequestHelper.jinit_2(this, jp1, jp2); this }

BasketRequestHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", JR.get(this$basicItemData, "ID"))
        this$num <- JR.send(this$request, "jm_getParameter_1", BasketData.jstatic_ITEMTOTALINBASKET())
}
JR.defineMethod(BasketRequestHelper.jclass, "jm_getFormData_0", BasketRequestHelper.jvm_getFormData_0)

BasketRequestHelper.jvm_addItemToBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(this$id) && !is.null(this$num)) {
                basket <- JR.send(JR.send(this$weblisketSession, "jm_getOrder_0"), "jm_getBasket_0")
                if (is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", this$id))) {
                    return(FALSE)
                }
                JR.send(basket, "jm_addItem_2", this$id, this$num)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfully added item to Basket", this, "addItemToBasket()")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "addItemToBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketRequestHelper.jclass, "jm_addItemToBasket_0", BasketRequestHelper.jvm_addItemToBasket_0)

BasketRequestHelper.jvm_removeItemFromBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(this$id)) {
                basket <- JR.send(JR.send(this$weblisketSession, "jm_getOrder_0"), "jm_getBasket_0")
                JR.send(basket, "jm_removeItem_1", this$id)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfully removed item from Basket", this, "removeItemFromBasket()")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removeItemFromBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketRequestHelper.jclass, "jm_removeItemFromBasket_0", BasketRequestHelper.jvm_removeItemFromBasket_0)

BasketRequestHelper.jvm_adjustBasket_0 <- function(this) {
        jcaught1 <- tryCatch({
            basket <- JR.send(JR.send(this$weblisketSession, "jm_getOrder_0"), "jm_getBasket_0")
            if (!is.null(this$id) && !is.null(this$num)) {
                JR.send(basket, "jm_adjustItem_2", this$id, this$num)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfull Adjusted Basket", this, "adjustBasket()")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "adjustBasket()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketRequestHelper.jclass, "jm_adjustBasket_0", BasketRequestHelper.jvm_adjustBasket_0)



