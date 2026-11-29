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

OnDemandResourcesFactory.jclass <- JR.newClass("OnDemandResourcesFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
OnDemandResourcesFactory.jclinitDone <- FALSE
OnDemandResourcesFactory.jclinit <- function() {
    if (!OnDemandResourcesFactory.jclinitDone) {
        OnDemandResourcesFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OnDemandResourcesFactory.jfields <- function(this) {
    invisible(NULL)
}
OnDemandResourcesFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OnDemandResourcesFactory.jfields(this)
    invisible(this)
}
OnDemandResourcesFactory.jnew_0 <- function() { this <- JR.newObject(OnDemandResourcesFactory.jclass); OnDemandResourcesFactory.jinit_0(this); this }

OnDemandResourcesFactory.jvm_size_0 <- function(this) {
        return(0)
}
JR.defineMethod(OnDemandResourcesFactory.jclass, "jm_size_0", OnDemandResourcesFactory.jvm_size_0)

OnDemandResourcesFactory.jvm_remove_1 <- function(this, layerId) {
        return(OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES())
}
JR.defineMethod(OnDemandResourcesFactory.jclass, "jm_remove_1", OnDemandResourcesFactory.jvm_remove_1)



