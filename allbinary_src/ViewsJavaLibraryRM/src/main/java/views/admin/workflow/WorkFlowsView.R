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

WorkFlowsView.jclass <- JR.newClass("WorkFlowsView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, workFlowsVector = NULL), FALSE)
WorkFlowsView.jclinitDone <- FALSE
WorkFlowsView.jclinit <- function() {
    if (!WorkFlowsView.jclinitDone) {
        WorkFlowsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowsView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

WorkFlowsView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        WorkFlowsView.jfields(this)
        this$workFlowsVector <- JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
    invisible(this)
}
WorkFlowsView.jnew_1 <- function(jp1) { this <- JR.newObject(WorkFlowsView.jclass); WorkFlowsView.jinit_1(this, jp1); this }

WorkFlowsView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(WorkFlowsView.jclass, "jm_addDomNodeInterfaces_0", WorkFlowsView.jvm_addDomNodeInterfaces_0)

WorkFlowsView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(WorkFlowsView.jclass, this, "jm_view_0"))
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
JR.defineMethod(WorkFlowsView.jclass, "jm_view_0", WorkFlowsView.jvm_view_0)

WorkFlowsView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", JR.get(WorkFlowData.jm_getInstance_0(), "WORKFLOWS"))
            size <- JR.send(this$workFlowsVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                workFlowInterface <- JR.send(this$workFlowsVector, "jm_get_1", index)
                    index <- JR.i32(index + 1)
                }
            }
            return(node)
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
JR.defineMethod(WorkFlowsView.jclass, "jm_toXmlNode_1", WorkFlowsView.jvm_toXmlNode_1)



