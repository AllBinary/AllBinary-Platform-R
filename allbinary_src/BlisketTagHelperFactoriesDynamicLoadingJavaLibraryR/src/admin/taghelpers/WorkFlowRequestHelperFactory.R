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
# package admin.taghelpers

WorkFlowRequestHelperFactory.jclass <- JR.newClass("WorkFlowRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
WorkFlowRequestHelperFactory.jcell_CLASSNAME <- NULL
WorkFlowRequestHelperFactory.jcell_FACTORYNAME <- NULL
WorkFlowRequestHelperFactory.jclinitDone <- FALSE
WorkFlowRequestHelperFactory.jclinit <- function() {
    if (!WorkFlowRequestHelperFactory.jclinitDone) {
        WorkFlowRequestHelperFactory.jclinitDone <<- TRUE
        WorkFlowRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.WorkFlowHelper"
        WorkFlowRequestHelperFactory.jcell_FACTORYNAME <<- "WorkFlowHelperFactory"
    }
    invisible(NULL)
}
WorkFlowRequestHelperFactory.jstatic_CLASSNAME <- function() { WorkFlowRequestHelperFactory.jclinit(); WorkFlowRequestHelperFactory.jcell_CLASSNAME }
WorkFlowRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { WorkFlowRequestHelperFactory.jclinit(); WorkFlowRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
WorkFlowRequestHelperFactory.jstatic_FACTORYNAME <- function() { WorkFlowRequestHelperFactory.jclinit(); WorkFlowRequestHelperFactory.jcell_FACTORYNAME }
WorkFlowRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { WorkFlowRequestHelperFactory.jclinit(); WorkFlowRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

WorkFlowRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

WorkFlowRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WorkFlowRequestHelperFactory.jfields(this)
    invisible(this)
}
WorkFlowRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(WorkFlowRequestHelperFactory.jclass); WorkFlowRequestHelperFactory.jinit_0(this); this }

WorkFlowRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(WorkFlowRequestHelperFactory.jstatic_FACTORYNAME(), WorkFlowRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(WorkFlowRequestHelperFactory.jclass, "jm_getInstance_2", WorkFlowRequestHelperFactory.jvm_getInstance_2)



