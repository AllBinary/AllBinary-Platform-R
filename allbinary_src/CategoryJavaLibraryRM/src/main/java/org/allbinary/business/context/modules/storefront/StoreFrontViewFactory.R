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
# package org.allbinary.business.context.modules.storefront

StoreFrontViewFactory.jclass <- JR.newClass("StoreFrontViewFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreFrontViewFactory.jclinitDone <- FALSE
StoreFrontViewFactory.jclinit <- function() {
    if (!StoreFrontViewFactory.jclinitDone) {
        StoreFrontViewFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontViewFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreFrontViewFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontViewFactory.jfields(this)
    invisible(this)
}
StoreFrontViewFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontViewFactory.jclass); StoreFrontViewFactory.jinit_0(this); this }

StoreFrontViewFactory.jm_getInstance_1 <- function(storeName) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            storeFronts <- JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0")
            return(StoreFrontView.jnew_1(JR.send(storeFronts, "jm_getStoreFrontInterface_1", storeName)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "StoreFrontFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



