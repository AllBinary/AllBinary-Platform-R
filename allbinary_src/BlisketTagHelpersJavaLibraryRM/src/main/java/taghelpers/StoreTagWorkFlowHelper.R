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
# package taghelpers

StoreTagWorkFlowHelper.jclass <- JR.newClass("StoreTagWorkFlowHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, storeWorkFlowInterface = NULL), FALSE)
StoreTagWorkFlowHelper.jclinitDone <- FALSE
StoreTagWorkFlowHelper.jclinit <- function() {
    if (!StoreTagWorkFlowHelper.jclinitDone) {
        StoreTagWorkFlowHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreTagWorkFlowHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreTagWorkFlowHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    StoreTagWorkFlowHelper.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties: ", JR.str(JR.toString(hashMap))), this, "StoreTagWorkFlowHelper()")
        }
        this$storeWorkFlowInterface <- JR.send(StoreTagWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, hashMap, pageContext)
    invisible(this)
}
StoreTagWorkFlowHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreTagWorkFlowHelper.jclass); StoreTagWorkFlowHelper.jinit_2(this, jp1, jp2); this }

StoreTagWorkFlowHelper.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", "Process", this, JR.get(this$commonStrings, "PROCESS"))
            }
            return(JR.send(this$storeWorkFlowInterface, "jm_process_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to process workflow: "
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreTagWorkFlowHelper.jclass, "jm_process_0", StoreTagWorkFlowHelper.jvm_process_0)



