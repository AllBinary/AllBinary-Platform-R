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
# package org.allbinary.data.tables.user.commerce.inventory.item.special

SpecialItemsEntityFactory.jclass <- JR.newClass("SpecialItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
SpecialItemsEntityFactory.jcell_instance <- NULL
SpecialItemsEntityFactory.jclinitDone <- FALSE
SpecialItemsEntityFactory.jclinit <- function() {
    if (!SpecialItemsEntityFactory.jclinitDone) {
        SpecialItemsEntityFactory.jclinitDone <<- TRUE
        SpecialItemsEntityFactory.jcell_instance <<- SpecialItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
SpecialItemsEntityFactory.jstatic_instance <- function() { SpecialItemsEntityFactory.jclinit(); SpecialItemsEntityFactory.jcell_instance }
SpecialItemsEntityFactory.jsetstatic_instance <- function(jvalue) { SpecialItemsEntityFactory.jclinit(); SpecialItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SpecialItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

SpecialItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialItemsEntityFactory.jfields(this)
    invisible(this)
}
SpecialItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(SpecialItemsEntityFactory.jclass); SpecialItemsEntityFactory.jinit_0(this); this }

SpecialItemsEntityFactory.jm_getInstance_0 <- function() {
        return(SpecialItemsEntityFactory.jstatic_instance())
}

SpecialItemsEntityFactory.jvm_getSpecialItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(SpecialItemsEntity.jnew_0())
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
JR.defineMethod(SpecialItemsEntityFactory.jclass, "jm_getSpecialItemsEntityInstance_0", SpecialItemsEntityFactory.jvm_getSpecialItemsEntityInstance_0)



