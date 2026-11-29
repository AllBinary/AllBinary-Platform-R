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

StoreFrontFactory.jclass <- JR.newClass("StoreFrontFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
StoreFrontFactory.jclinitDone <- FALSE
StoreFrontFactory.jclinit <- function() {
    if (!StoreFrontFactory.jclinitDone) {
        StoreFrontFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontFactory.jfields(this)
    invisible(this)
}
StoreFrontFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontFactory.jclass); StoreFrontFactory.jinit_0(this); this }

StoreFrontFactory.jm_getInstance_1 <- function(storeName) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            storeFronts <- JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0")
            return(JR.send(storeFronts, "jm_getStoreFrontInterface_1", storeName))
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



