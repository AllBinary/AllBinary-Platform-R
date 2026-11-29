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
# package org.allbinary.data.tables.user.commerce.inventory.item.customs

CustomItemsEntityFactory.jclass <- JR.newClass("CustomItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CustomItemsEntityFactory.jcell_instance <- NULL
CustomItemsEntityFactory.jclinitDone <- FALSE
CustomItemsEntityFactory.jclinit <- function() {
    if (!CustomItemsEntityFactory.jclinitDone) {
        CustomItemsEntityFactory.jclinitDone <<- TRUE
        CustomItemsEntityFactory.jcell_instance <<- CustomItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
CustomItemsEntityFactory.jstatic_instance <- function() { CustomItemsEntityFactory.jclinit(); CustomItemsEntityFactory.jcell_instance }
CustomItemsEntityFactory.jsetstatic_instance <- function(jvalue) { CustomItemsEntityFactory.jclinit(); CustomItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CustomItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CustomItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomItemsEntityFactory.jfields(this)
    invisible(this)
}
CustomItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(CustomItemsEntityFactory.jclass); CustomItemsEntityFactory.jinit_0(this); this }

CustomItemsEntityFactory.jm_getInstance_0 <- function() {
        return(CustomItemsEntityFactory.jstatic_instance())
}

CustomItemsEntityFactory.jvm_getCustomItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(CustomItemsEntity.jnew_0())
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
JR.defineMethod(CustomItemsEntityFactory.jclass, "jm_getCustomItemsEntityInstance_0", CustomItemsEntityFactory.jvm_getCustomItemsEntityInstance_0)



