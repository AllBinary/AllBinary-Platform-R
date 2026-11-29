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
# package org.allbinary.business.user.commerce.inventory.order

#Retrieves a single order for a user
OrderHistoryFactory.jclass <- JR.newClass("OrderHistoryFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OrderHistoryFactory.jclinitDone <- FALSE
OrderHistoryFactory.jclinit <- function() {
    if (!OrderHistoryFactory.jclinitDone) {
        OrderHistoryFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OrderHistoryFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHistoryFactory.jfields(this)
    invisible(this)
}
OrderHistoryFactory.jnew_0 <- function() { this <- JR.newObject(OrderHistoryFactory.jclass); OrderHistoryFactory.jinit_0(this); this }

OrderHistoryFactory.jm_getInstance_1 <- function(id) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            orderHistoryEntityInterface <- OrderHistoryEntity.jnew_0()
            return(JR.send(orderHistoryEntityInterface, "jm_getOrder_1", id))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "OrderHistoryFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



