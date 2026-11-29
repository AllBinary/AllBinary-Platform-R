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

ShippingHelper.jclass <- JR.newClass("ShippingHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, storeFrontInterface = NULL, propertiesHashMap = NULL, pageContext = NULL, request = NULL, shippingType = NULL), FALSE)
ShippingHelper.jclinitDone <- FALSE
ShippingHelper.jclinit <- function() {
    if (!ShippingHelper.jclinitDone) {
        ShippingHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    ShippingHelper.jfields(this)
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        }
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
ShippingHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShippingHelper.jclass); ShippingHelper.jinit_2(this, jp1, jp2); this }

ShippingHelper.jvm_getFormData_0 <- function(this) {
        this$shippingType <- JR.send(this$request, "jm_getParameter_1", ShippingMethodData.jstatic_NAME())
}
JR.defineMethod(ShippingHelper.jclass, "jm_getFormData_0", ShippingHelper.jvm_getFormData_0)

ShippingHelper.jvm_setShippingType_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Set Shipping Type"
            order <- JR.send(this$weblisketSession, "jm_getOrder_0")
            JR.send(order, "jm_setShippingMethod_1", this$shippingType)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "setShippingType()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view Shipping Type"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setShippingType()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingHelper.jclass, "jm_setShippingType_0", ShippingHelper.jvm_setShippingType_0)



