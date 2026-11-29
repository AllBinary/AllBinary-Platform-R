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
# package org.allbinary.business.context.modules.storefront.statistics.users

StoreFrontUsersStatisticsView.jclass <- JR.newClass("StoreFrontUsersStatisticsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(storeFrontUsersStatisticsInterface = NULL), FALSE)
StoreFrontUsersStatisticsView.jclinitDone <- FALSE
StoreFrontUsersStatisticsView.jclinit <- function() {
    if (!StoreFrontUsersStatisticsView.jclinitDone) {
        StoreFrontUsersStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontUsersStatisticsView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreFrontUsersStatisticsView.jinit_1 <- function(this, storeFrontUsersStatisticsInterface) {
    JObject.jinit_0(this)
    StoreFrontUsersStatisticsView.jfields(this)
        this$storeFrontUsersStatisticsInterface <- storeFrontUsersStatisticsInterface
    invisible(this)
}
StoreFrontUsersStatisticsView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontUsersStatisticsView.jclass); StoreFrontUsersStatisticsView.jinit_1(this, jp1); this }

StoreFrontUsersStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$storeFrontUsersStatisticsInterface, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(StoreFrontUsersStatisticsData.jm_getInstance_0(), "NAME"), hashMap)
        return(node)
}
JR.defineMethod(StoreFrontUsersStatisticsView.jclass, "jm_toXmlNode_1", StoreFrontUsersStatisticsView.jvm_toXmlNode_1)



