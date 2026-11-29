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
# package views.admin.inventory.listings

InventoryViewFactory.jclass <- JR.newClass("InventoryViewFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InventoryViewFactory.jclinitDone <- FALSE
InventoryViewFactory.jclinit <- function() {
    if (!InventoryViewFactory.jclinitDone) {
        InventoryViewFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryViewFactory.jfields <- function(this) {
    invisible(NULL)
}

InventoryViewFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryViewFactory.jfields(this)
    invisible(this)
}
InventoryViewFactory.jnew_0 <- function() { this <- JR.newObject(InventoryViewFactory.jclass); InventoryViewFactory.jinit_0(this); this }

InventoryViewFactory.jm_getInstance_1 <- function(searchRequest) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(InventorySearch.jnew_1(searchRequest))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "InventoryViewFactory", "getInstance(SearchRequest)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



