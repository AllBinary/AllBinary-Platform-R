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

BasketHelper.jclass <- JR.newClass("BasketHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, storeFrontInterface = NULL, propertiesHashMap = NULL, pageContext = NULL, MAX = 0), FALSE)
BasketHelper.jclinitDone <- FALSE
BasketHelper.jclinit <- function() {
    if (!BasketHelper.jclinitDone) {
        BasketHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasketHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$MAX <- 200
    invisible(NULL)
}

BasketHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    BasketHelper.jfields(this)
        this$propertiesHashMap <- hashMap
        this$pageContext <- pageContext
        storeName <- JR.send(this$propertiesHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        }
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
    invisible(this)
}
BasketHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasketHelper.jclass); BasketHelper.jinit_2(this, jp1, jp2); this }

BasketHelper.jvm_isBasketEmpty_0 <- function(this) {
        jcaught1 <- tryCatch({
            basket <- JR.send(JR.send(this$weblisketSession, "jm_getOrder_0"), "jm_getBasket_0")
            if (JR.send(JR.send(basket, "jm_getNumberOfItems_0"), "jm_intValue_0") <= 0) {
                return(TRUE)
            } else {
                return(FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isBasketEmpty()", e)
            }
            return(TRUE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasketHelper.jclass, "jm_isBasketEmpty_0", BasketHelper.jvm_isBasketEmpty_0)



