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
# package views.admin.workflow

WorkFlowView.jclass <- JR.newClass("WorkFlowView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, workFlowInterface = NULL), FALSE)
WorkFlowView.jclinitDone <- FALSE
WorkFlowView.jclinit <- function() {
    if (!WorkFlowView.jclinitDone) {
        WorkFlowView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

WorkFlowView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        WorkFlowView.jfields(this)
    invisible(this)
}
WorkFlowView.jnew_1 <- function(jp1) { this <- JR.newObject(WorkFlowView.jclass); WorkFlowView.jinit_1(this, jp1); this }

WorkFlowView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowView.jclass, "jm_toXmlNode_1", WorkFlowView.jvm_toXmlNode_1)

WorkFlowView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(WorkFlowView.jclass, "jm_addDomNodeInterfaces_0", WorkFlowView.jvm_addDomNodeInterfaces_0)

WorkFlowView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(WorkFlowView.jclass, this, "jm_view_0"))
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
JR.defineMethod(WorkFlowView.jclass, "jm_view_0", WorkFlowView.jvm_view_0)



