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
# package org.allbinary.logic.visual.transform.data

TransformStoreDocument.jclass <- JR.newClass("TransformStoreDocument", function() TransformHttpRequestDocument.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformStoreDocument.jclinitDone <- FALSE
TransformStoreDocument.jclinit <- function() {
    if (!TransformStoreDocument.jclinitDone) {
        TransformStoreDocument.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformStoreDocument.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformStoreDocument.jinit_2 <- function(this, pageContext, weblisketSession) {
        TransformHttpRequestDocument.jinit_2(this, pageContext, weblisketSession)
        TransformStoreDocument.jfields(this)
        jcaught1 <- tryCatch({
            storeName <- JR.send(weblisketSession, "jm_getStoreName_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Using Session StoreName: ", JR.str(storeName)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            }
            JR.send(JR.send(this, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(StoreFrontViewFactory.jm_getInstance_1(storeName), "jm_toXmlNode_1", JR.send(this, "jm_getDoc_0")))
            JR.send(JR.send(this, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(RequestParams.jnew_1(JR.send(pageContext, "jm_getRequest_0")), "jm_toXmlNode_1", JR.send(this, "jm_getDoc_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
TransformStoreDocument.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformStoreDocument.jclass); TransformStoreDocument.jinit_2(this, jp1, jp2); this }

TransformStoreDocument.jinit_1 <- function(this, searchRequest) {
        TransformHttpRequestDocument.jinit_1(this, searchRequest)
        TransformStoreDocument.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(JR.send(this, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(StoreFrontViewFactory.jm_getInstance_1(JR.send(JR.send(searchRequest, "jm_getStoreFront_0"), "jm_getName_0")), "jm_toXmlNode_1", JR.send(this, "jm_getDoc_0")))
            JR.send(JR.send(this, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(JR.send(searchRequest, "jm_getParams_0"), "jm_getParamsNode_1", JR.send(this, "jm_getDoc_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
TransformStoreDocument.jnew_1 <- function(jp1) { this <- JR.newObject(TransformStoreDocument.jclass); TransformStoreDocument.jinit_1(this, jp1); this }



