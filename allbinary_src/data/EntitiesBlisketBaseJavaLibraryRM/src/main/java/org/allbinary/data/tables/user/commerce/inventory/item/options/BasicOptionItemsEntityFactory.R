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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

BasicOptionItemsEntityFactory.jclass <- JR.newClass("BasicOptionItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicOptionItemsEntityFactory.jcell_instance <- NULL
BasicOptionItemsEntityFactory.jclinitDone <- FALSE
BasicOptionItemsEntityFactory.jclinit <- function() {
    if (!BasicOptionItemsEntityFactory.jclinitDone) {
        BasicOptionItemsEntityFactory.jclinitDone <<- TRUE
        BasicOptionItemsEntityFactory.jcell_instance <<- BasicOptionItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
BasicOptionItemsEntityFactory.jstatic_instance <- function() { BasicOptionItemsEntityFactory.jclinit(); BasicOptionItemsEntityFactory.jcell_instance }
BasicOptionItemsEntityFactory.jsetstatic_instance <- function(jvalue) { BasicOptionItemsEntityFactory.jclinit(); BasicOptionItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicOptionItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicOptionItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicOptionItemsEntityFactory.jfields(this)
    invisible(this)
}
BasicOptionItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(BasicOptionItemsEntityFactory.jclass); BasicOptionItemsEntityFactory.jinit_0(this); this }

BasicOptionItemsEntityFactory.jm_getInstance_0 <- function() {
        return(BasicOptionItemsEntityFactory.jstatic_instance())
}

BasicOptionItemsEntityFactory.jvm_getBasicOptionItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(BasicOptionItemsEntity.jnew_0())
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
JR.defineMethod(BasicOptionItemsEntityFactory.jclass, "jm_getBasicOptionItemsEntityInstance_0", BasicOptionItemsEntityFactory.jvm_getBasicOptionItemsEntityInstance_0)



