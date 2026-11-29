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
# package views.business.context.modules.storefront.customizer.hedges.header

TopBarView.jclass <- JR.newClass("TopBarView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, heading = NULL), FALSE)
TopBarView.jclinitDone <- FALSE
TopBarView.jclinit <- function() {
    if (!TopBarView.jclinitDone) {
        TopBarView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopBarView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TopBarView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        TopBarView.jfields(this)
    invisible(this)
}
TopBarView.jnew_1 <- function(jp1) { this <- JR.newObject(TopBarView.jclass); TopBarView.jinit_1(this, jp1); this }

TopBarView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(TopBarView.jclass, "jm_addDomNodeInterfaces_0", TopBarView.jvm_addDomNodeInterfaces_0)

TopBarView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            return(JR.send(this$heading, "jm_toXmlNode_1", document))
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
JR.defineMethod(TopBarView.jclass, "jm_toXmlNode_1", TopBarView.jvm_toXmlNode_1)

TopBarView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(TopBarView.jclass, this, "jm_view_0"))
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
JR.defineMethod(TopBarView.jclass, "jm_view_0", TopBarView.jvm_view_0)



