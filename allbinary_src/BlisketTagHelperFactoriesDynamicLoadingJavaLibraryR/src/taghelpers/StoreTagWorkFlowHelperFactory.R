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

StoreTagWorkFlowHelperFactory.jclass <- JR.newClass("StoreTagWorkFlowHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StoreTagWorkFlowHelperFactory.jcell_CLASSNAME <- NULL
StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME <- NULL
StoreTagWorkFlowHelperFactory.jclinitDone <- FALSE
StoreTagWorkFlowHelperFactory.jclinit <- function() {
    if (!StoreTagWorkFlowHelperFactory.jclinitDone) {
        StoreTagWorkFlowHelperFactory.jclinitDone <<- TRUE
        StoreTagWorkFlowHelperFactory.jcell_CLASSNAME <<- "taghelpers.StoreTagWorkFlowHelper"
        StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME <<- "taghelpers.StoreTagWorkFlowHelperFactory"
    }
    invisible(NULL)
}
StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME <- function() { StoreTagWorkFlowHelperFactory.jclinit(); StoreTagWorkFlowHelperFactory.jcell_CLASSNAME }
StoreTagWorkFlowHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StoreTagWorkFlowHelperFactory.jclinit(); StoreTagWorkFlowHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME <- function() { StoreTagWorkFlowHelperFactory.jclinit(); StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME }
StoreTagWorkFlowHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StoreTagWorkFlowHelperFactory.jclinit(); StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StoreTagWorkFlowHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreTagWorkFlowHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreTagWorkFlowHelperFactory.jfields(this)
    invisible(this)
}
StoreTagWorkFlowHelperFactory.jnew_0 <- function() { this <- JR.newObject(StoreTagWorkFlowHelperFactory.jclass); StoreTagWorkFlowHelperFactory.jinit_0(this); this }

StoreTagWorkFlowHelperFactory.jvm_getInstance_2 <- function(this, propertiesHashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME(), StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME(), propertiesHashMap, pageContext))
}
JR.defineMethod(StoreTagWorkFlowHelperFactory.jclass, "jm_getInstance_2", StoreTagWorkFlowHelperFactory.jvm_getInstance_2)



