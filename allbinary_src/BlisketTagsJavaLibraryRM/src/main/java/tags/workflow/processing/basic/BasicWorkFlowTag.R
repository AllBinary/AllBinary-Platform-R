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
# package tags.workflow.processing.basic

#and remove the hidden fields
BasicWorkFlowTag.jclass <- JR.newClass("BasicWorkFlowTag", function() StoreWorkFlowTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicWorkFlowTag.jclinitDone <- FALSE
BasicWorkFlowTag.jclinit <- function() {
    if (!BasicWorkFlowTag.jclinitDone) {
        BasicWorkFlowTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicWorkFlowTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicWorkFlowTag.jinit_0 <- function(this) {
    StoreWorkFlowTag.jinit_0(this)
    BasicWorkFlowTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
BasicWorkFlowTag.jnew_0 <- function() { this <- JR.newObject(BasicWorkFlowTag.jclass); BasicWorkFlowTag.jinit_0(this); this }

BasicWorkFlowTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", DynamicObjectData.jstatic_NAME(), "workflows.template.data.BasicStoreWorkFlow")
            return(JR.sendSuper(BasicWorkFlowTag.jclass, this, "jm_doStartTag_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreWorkFlowTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicWorkFlowTag.jclass, "jm_doStartTag_0", BasicWorkFlowTag.jvm_doStartTag_0)



