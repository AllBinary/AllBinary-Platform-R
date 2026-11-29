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
# package views.business.context.modules.storefront.customizer.includes.globals

GlobalsView.jclass <- JR.newClass("GlobalsView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, globalsValidation = NULL), FALSE)
GlobalsView.jclinitDone <- FALSE
GlobalsView.jclinit <- function() {
    if (!GlobalsView.jclinitDone) {
        GlobalsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GlobalsView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GlobalsView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        GlobalsView.jfields(this)
        this$globalsValidation <- GlobalsValidation.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
    invisible(this)
}
GlobalsView.jnew_1 <- function(jp1) { this <- JR.newObject(GlobalsView.jclass); GlobalsView.jinit_1(this, jp1); this }

GlobalsView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this$globalsValidation)
}
JR.defineMethod(GlobalsView.jclass, "jm_addDomNodeInterfaces_0", GlobalsView.jvm_addDomNodeInterfaces_0)

GlobalsView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            return(JR.send(this$globalsValidation, "jm_toXmlNode_1", document))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GlobalsView.jclass, "jm_toXmlNode_1", GlobalsView.jvm_toXmlNode_1)

GlobalsView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(GlobalsView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GlobalsView.jclass, "jm_view_0", GlobalsView.jvm_view_0)



