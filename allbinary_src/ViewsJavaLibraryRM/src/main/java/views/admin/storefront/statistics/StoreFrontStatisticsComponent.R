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
# package views.admin.storefront.statistics

StoreFrontStatisticsComponent.jclass <- JR.newClass("StoreFrontStatisticsComponent", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL, newStoreFrontInterface = NULL, domNodeInterface = NULL), FALSE)
StoreFrontStatisticsComponent.jclinitDone <- FALSE
StoreFrontStatisticsComponent.jclinit <- function() {
    if (!StoreFrontStatisticsComponent.jclinitDone) {
        StoreFrontStatisticsComponent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontStatisticsComponent.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontStatisticsComponent.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        StoreFrontStatisticsComponent.jfields(this)
        this$newStoreFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(transformInfoInterface, "jm_getStoreName_0"))
        this$domNodeInterface <- RealTimeStoreFrontStatisticsView.jnew_2(RealTimeStoreFrontStatistics.jnew_1(this$newStoreFrontInterface), JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getRole_0"))
    invisible(this)
}
StoreFrontStatisticsComponent.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontStatisticsComponent.jclass); StoreFrontStatisticsComponent.jinit_1(this, jp1); this }

StoreFrontStatisticsComponent.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this$domNodeInterface)
}
JR.defineMethod(StoreFrontStatisticsComponent.jclass, "jm_addDomNodeInterfaces_0", StoreFrontStatisticsComponent.jvm_addDomNodeInterfaces_0)

StoreFrontStatisticsComponent.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(StoreFrontStatisticsComponent.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontStatisticsComponent.jclass, "jm_view_0", StoreFrontStatisticsComponent.jvm_view_0)



