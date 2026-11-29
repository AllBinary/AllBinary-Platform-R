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
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

PermissionItemsEntityFactory.jclass <- JR.newClass("PermissionItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PermissionItemsEntityFactory.jcell_instance <- NULL
PermissionItemsEntityFactory.jclinitDone <- FALSE
PermissionItemsEntityFactory.jclinit <- function() {
    if (!PermissionItemsEntityFactory.jclinitDone) {
        PermissionItemsEntityFactory.jclinitDone <<- TRUE
        PermissionItemsEntityFactory.jcell_instance <<- PermissionItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
PermissionItemsEntityFactory.jstatic_instance <- function() { PermissionItemsEntityFactory.jclinit(); PermissionItemsEntityFactory.jcell_instance }
PermissionItemsEntityFactory.jsetstatic_instance <- function(jvalue) { PermissionItemsEntityFactory.jclinit(); PermissionItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PermissionItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PermissionItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PermissionItemsEntityFactory.jfields(this)
    invisible(this)
}
PermissionItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(PermissionItemsEntityFactory.jclass); PermissionItemsEntityFactory.jinit_0(this); this }

PermissionItemsEntityFactory.jm_getInstance_0 <- function() {
        return(PermissionItemsEntityFactory.jstatic_instance())
}

PermissionItemsEntityFactory.jm_getPermissionItemsEntityInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(PermissionItemsEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "PermissionItemsEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



