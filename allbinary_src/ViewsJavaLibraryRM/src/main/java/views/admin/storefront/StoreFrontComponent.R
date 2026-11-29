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
# package views.admin.storefront

StoreFrontComponent.jclass <- JR.newClass("StoreFrontComponent", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL, newStoreFrontInterface = NULL), FALSE)
StoreFrontComponent.jclinitDone <- FALSE
StoreFrontComponent.jclinit <- function() {
    if (!StoreFrontComponent.jclinitDone) {
        StoreFrontComponent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontComponent.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreFrontComponent.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        StoreFrontComponent.jfields(this)
        this$newStoreFrontInterface <- StoreFront.jnew_1(JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0"))
        if (is.null(JR.send(this$newStoreFrontInterface, "jm_getName_0"))) {
            JR.send(this$newStoreFrontInterface, "jm_setName_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        }
    invisible(this)
}
StoreFrontComponent.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontComponent.jclass); StoreFrontComponent.jinit_1(this, jp1); this }

StoreFrontComponent.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.sendSuper(StoreFrontComponent.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontComponent.jclass, "jm_view_0", StoreFrontComponent.jvm_view_0)



