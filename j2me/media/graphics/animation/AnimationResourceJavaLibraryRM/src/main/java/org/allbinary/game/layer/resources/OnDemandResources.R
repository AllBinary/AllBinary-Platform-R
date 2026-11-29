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
# package org.allbinary.game.layer.resources

OnDemandResources.jclass <- JR.newClass("OnDemandResources", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES <- NULL
OnDemandResources.jclinitDone <- FALSE
OnDemandResources.jclinit <- function() {
    if (!OnDemandResources.jclinitDone) {
        OnDemandResources.jclinitDone <<- TRUE
        OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES <<- OnDemandResources.jnew_0()
    }
    invisible(NULL)
}
OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES <- function() { OnDemandResources.jclinit(); OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES }
OnDemandResources.jsetstatic_NULL_ON_DEMAND_RESOURCES <- function(jvalue) { OnDemandResources.jclinit(); OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES <<- jvalue; invisible(jvalue) }

OnDemandResources.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OnDemandResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OnDemandResources.jfields(this)
    invisible(this)
}
OnDemandResources.jnew_0 <- function() { this <- JR.newObject(OnDemandResources.jclass); OnDemandResources.jinit_0(this); this }

OnDemandResources.jvm_waitFor_0 <- function(this) {
}
JR.defineMethod(OnDemandResources.jclass, "jm_waitFor_0", OnDemandResources.jvm_waitFor_0)

OnDemandResources.jvm_init_0 <- function(this) {
}
JR.defineMethod(OnDemandResources.jclass, "jm_init_0", OnDemandResources.jvm_init_0)

OnDemandResources.jvm_initAt_5 <- function(this, imageCache, resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index) {
        return(0)
}
JR.defineMethod(OnDemandResources.jclass, "jm_initAt_5", OnDemandResources.jvm_initAt_5)



