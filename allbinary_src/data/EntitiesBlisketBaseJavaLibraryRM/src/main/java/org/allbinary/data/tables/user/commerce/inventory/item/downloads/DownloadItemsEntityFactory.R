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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

DownloadItemsEntityFactory.jclass <- JR.newClass("DownloadItemsEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DownloadItemsEntityFactory.jcell_instance <- NULL
DownloadItemsEntityFactory.jclinitDone <- FALSE
DownloadItemsEntityFactory.jclinit <- function() {
    if (!DownloadItemsEntityFactory.jclinitDone) {
        DownloadItemsEntityFactory.jclinitDone <<- TRUE
        DownloadItemsEntityFactory.jcell_instance <<- DownloadItemsEntityFactory.jnew_0()
    }
    invisible(NULL)
}
DownloadItemsEntityFactory.jstatic_instance <- function() { DownloadItemsEntityFactory.jclinit(); DownloadItemsEntityFactory.jcell_instance }
DownloadItemsEntityFactory.jsetstatic_instance <- function(jvalue) { DownloadItemsEntityFactory.jclinit(); DownloadItemsEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DownloadItemsEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

DownloadItemsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DownloadItemsEntityFactory.jfields(this)
    invisible(this)
}
DownloadItemsEntityFactory.jnew_0 <- function() { this <- JR.newObject(DownloadItemsEntityFactory.jclass); DownloadItemsEntityFactory.jinit_0(this); this }

DownloadItemsEntityFactory.jm_getInstance_0 <- function() {
        return(DownloadItemsEntityFactory.jstatic_instance())
}

DownloadItemsEntityFactory.jvm_getDownloadItemsEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(DownloadItemsEntity.jnew_0())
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
JR.defineMethod(DownloadItemsEntityFactory.jclass, "jm_getDownloadItemsEntityInstance_0", DownloadItemsEntityFactory.jvm_getDownloadItemsEntityInstance_0)



