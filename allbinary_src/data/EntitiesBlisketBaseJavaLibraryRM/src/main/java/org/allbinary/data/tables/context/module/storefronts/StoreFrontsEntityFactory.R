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
# package org.allbinary.data.tables.context.module.storefronts

StoreFrontsEntityFactory.jclass <- JR.newClass("StoreFrontsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreFrontsEntityFactory.jcell_instance <- NULL
StoreFrontsEntityFactory.jclinitDone <- FALSE
StoreFrontsEntityFactory.jclinit <- function() {
    if (!StoreFrontsEntityFactory.jclinitDone) {
        StoreFrontsEntityFactory.jclinitDone <<- TRUE
        StoreFrontsEntityFactory.jcell_instance <<- StoreFrontsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
StoreFrontsEntityFactory.jstatic_instance <- function() { StoreFrontsEntityFactory.jclinit(); StoreFrontsEntityFactory.jcell_instance }
StoreFrontsEntityFactory.jsetstatic_instance <- function(jvalue) { StoreFrontsEntityFactory.jclinit(); StoreFrontsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreFrontsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontsEntityFactory.jfields(this)
    invisible(this)
}
StoreFrontsEntityFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontsEntityFactory.jclass); StoreFrontsEntityFactory.jinit_0(this); this }

StoreFrontsEntityFactory.jm_getInstance_0 <- function() {
        return(StoreFrontsEntityFactory.jstatic_instance())
}

StoreFrontsEntityFactory.jvm_getStoreFrontsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(StoreFrontsEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsEntityFactory.jclass, "jm_getStoreFrontsEntityInstance_0", StoreFrontsEntityFactory.jvm_getStoreFrontsEntityInstance_0)



