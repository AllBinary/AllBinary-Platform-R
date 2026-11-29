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
# package org.allbinary.business.context.modules.storefront

StoreFrontView.jclass <- JR.newClass("StoreFrontView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, storeFrontInterface = NULL), FALSE)
StoreFrontView.jclinitDone <- FALSE
StoreFrontView.jclinit <- function() {
    if (!StoreFrontView.jclinitDone) {
        StoreFrontView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreFrontView.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    StoreFrontView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Constructing: StoreFrontView for: ", JR.str(JR.send(storeFrontInterface, "jm_getName_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        this$storeFrontInterface <- storeFrontInterface
    invisible(this)
}
StoreFrontView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontView.jclass); StoreFrontView.jinit_1(this, jp1); this }

StoreFrontView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$storeFrontInterface, "jm_toHashMap_0")
        storeFrontData <- StoreFrontData.jm_getInstance_0()
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontData, "CURRENTHOMEHOSTNAME"), JR.send(this$storeFrontInterface, "jm_getCurrentHomeHostName_0"))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontData, "CURRENTHOMEHOSTNAMEPATH"), JR.send(this$storeFrontInterface, "jm_getCurrentHomeHostNamePath_0"))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontData, "CURRENTHOSTNAME"), JR.send(this$storeFrontInterface, "jm_getCurrentHostName_0"))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontData, "CURRENTHOSTNAMEPATH"), JR.send(this$storeFrontInterface, "jm_getCurrentHostNamePath_0"))
        JR.send(hashMap, "jm_put_2", BasketData.jstatic_NAME(), JR.send(this$storeFrontInterface, "jm_getBasketName_0"))
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(storeFrontData, "NAME"), hashMap)
        return(node)
}
JR.defineMethod(StoreFrontView.jclass, "jm_toXmlNode_1", StoreFrontView.jvm_toXmlNode_1)



