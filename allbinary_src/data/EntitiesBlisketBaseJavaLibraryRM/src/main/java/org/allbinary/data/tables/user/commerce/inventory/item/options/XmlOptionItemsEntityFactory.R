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

XmlOptionItemsEntityFactory.jclass <- JR.newClass("XmlOptionItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
XmlOptionItemsEntityFactory.jcell_instance <- NULL
XmlOptionItemsEntityFactory.jclinitDone <- FALSE
XmlOptionItemsEntityFactory.jclinit <- function() {
    if (!XmlOptionItemsEntityFactory.jclinitDone) {
        XmlOptionItemsEntityFactory.jclinitDone <<- TRUE
        XmlOptionItemsEntityFactory.jcell_instance <<- XmlOptionItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
XmlOptionItemsEntityFactory.jstatic_instance <- function() { XmlOptionItemsEntityFactory.jclinit(); XmlOptionItemsEntityFactory.jcell_instance }
XmlOptionItemsEntityFactory.jsetstatic_instance <- function(jvalue) { XmlOptionItemsEntityFactory.jclinit(); XmlOptionItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

XmlOptionItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

XmlOptionItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XmlOptionItemsEntityFactory.jfields(this)
    invisible(this)
}
XmlOptionItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(XmlOptionItemsEntityFactory.jclass); XmlOptionItemsEntityFactory.jinit_0(this); this }

XmlOptionItemsEntityFactory.jm_getInstance_0 <- function() {
        return(XmlOptionItemsEntityFactory.jstatic_instance())
}

XmlOptionItemsEntityFactory.jvm_getXmlOptionItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(XmlOptionItemsEntity.jnew_0())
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
JR.defineMethod(XmlOptionItemsEntityFactory.jclass, "jm_getXmlOptionItemsEntityInstance_0", XmlOptionItemsEntityFactory.jvm_getXmlOptionItemsEntityInstance_0)



