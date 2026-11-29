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

WorkFlowHelperFactory.jclass <- JR.newClass("WorkFlowHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
WorkFlowHelperFactory.jcell_CLASSNAME <- NULL
WorkFlowHelperFactory.jcell_FACTORYNAME <- NULL
WorkFlowHelperFactory.jclinitDone <- FALSE
WorkFlowHelperFactory.jclinit <- function() {
    if (!WorkFlowHelperFactory.jclinitDone) {
        WorkFlowHelperFactory.jclinitDone <<- TRUE
        WorkFlowHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.WorkFlowHelper"
        WorkFlowHelperFactory.jcell_FACTORYNAME <<- "WorkFlowHelperFactory"
    }
    invisible(NULL)
}
WorkFlowHelperFactory.jstatic_CLASSNAME <- function() { WorkFlowHelperFactory.jclinit(); WorkFlowHelperFactory.jcell_CLASSNAME }
WorkFlowHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { WorkFlowHelperFactory.jclinit(); WorkFlowHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
WorkFlowHelperFactory.jstatic_FACTORYNAME <- function() { WorkFlowHelperFactory.jclinit(); WorkFlowHelperFactory.jcell_FACTORYNAME }
WorkFlowHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { WorkFlowHelperFactory.jclinit(); WorkFlowHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

WorkFlowHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

WorkFlowHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WorkFlowHelperFactory.jfields(this)
    invisible(this)
}
WorkFlowHelperFactory.jnew_0 <- function() { this <- JR.newObject(WorkFlowHelperFactory.jclass); WorkFlowHelperFactory.jinit_0(this); this }

WorkFlowHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(WorkFlowHelperFactory.jstatic_FACTORYNAME(), WorkFlowHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(WorkFlowHelperFactory.jclass, "jm_getInstance_2", WorkFlowHelperFactory.jvm_getInstance_2)



