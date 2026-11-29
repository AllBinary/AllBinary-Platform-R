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
# package views.business.context.modules.storefront

HttpStoreComponentView.jclass <- JR.newClass("HttpStoreComponentView", function() HttpComponentView.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
HttpStoreComponentView.jclinitDone <- FALSE
HttpStoreComponentView.jclinit <- function() {
    if (!HttpStoreComponentView.jclinitDone) {
        HttpStoreComponentView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HttpStoreComponentView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

HttpStoreComponentView.jinit_1 <- function(this, transformInfoInterface) {
        HttpComponentView.jinit_1(this, transformInfoInterface)
        HttpStoreComponentView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setTransformDocumentInterface_1", TransformStoreDocumentFactory.jm_getInstance_2(JR.send(this, "jm_getPageContext_0"), JR.send(this, "jm_getWeblisketSession_0")))
    invisible(this)
}
HttpStoreComponentView.jnew_1 <- function(jp1) { this <- JR.newObject(HttpStoreComponentView.jclass); HttpStoreComponentView.jinit_1(this, jp1); this }

HttpStoreComponentView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "view")
            }
            JR.send(this, "jm_toXmlDoc_0")
            success <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_getDoc_0"))
            result <- JR.send(StoreTransformer.jnew_2(this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0")), "jm_translate_1", success)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HttpStoreComponentView.jclass, "jm_view_0", HttpStoreComponentView.jvm_view_0)



