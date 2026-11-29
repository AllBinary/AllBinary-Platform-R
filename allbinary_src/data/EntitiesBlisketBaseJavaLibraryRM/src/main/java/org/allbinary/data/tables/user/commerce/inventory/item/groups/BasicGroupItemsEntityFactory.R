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
# package org.allbinary.data.tables.user.commerce.inventory.item.groups

BasicGroupItemsEntityFactory.jclass <- JR.newClass("BasicGroupItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicGroupItemsEntityFactory.jcell_instance <- NULL
BasicGroupItemsEntityFactory.jclinitDone <- FALSE
BasicGroupItemsEntityFactory.jclinit <- function() {
    if (!BasicGroupItemsEntityFactory.jclinitDone) {
        BasicGroupItemsEntityFactory.jclinitDone <<- TRUE
        BasicGroupItemsEntityFactory.jcell_instance <<- BasicGroupItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
BasicGroupItemsEntityFactory.jstatic_instance <- function() { BasicGroupItemsEntityFactory.jclinit(); BasicGroupItemsEntityFactory.jcell_instance }
BasicGroupItemsEntityFactory.jsetstatic_instance <- function(jvalue) { BasicGroupItemsEntityFactory.jclinit(); BasicGroupItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicGroupItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicGroupItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGroupItemsEntityFactory.jfields(this)
    invisible(this)
}
BasicGroupItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsEntityFactory.jclass); BasicGroupItemsEntityFactory.jinit_0(this); this }

BasicGroupItemsEntityFactory.jm_getInstance_0 <- function() {
        return(BasicGroupItemsEntityFactory.jstatic_instance())
}

BasicGroupItemsEntityFactory.jvm_getBasicGroupItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(BasicGroupItemsEntity.jnew_0())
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
JR.defineMethod(BasicGroupItemsEntityFactory.jclass, "jm_getBasicGroupItemsEntityInstance_0", BasicGroupItemsEntityFactory.jvm_getBasicGroupItemsEntityInstance_0)



