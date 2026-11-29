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
# package org.allbinary.game.resource

ResourceRelativeRelationshipFactory.jclass <- JR.newClass("ResourceRelativeRelationshipFactory", function() JObject.jclass, function() list(ResourceRelativeRelationshipFactoryInterface.jclass),
    list(basicArrayListUtil = NULL, hashtable = NULL, initialized = FALSE), FALSE)
ResourceRelativeRelationshipFactory.jclinitDone <- FALSE
ResourceRelativeRelationshipFactory.jclinit <- function() {
    if (!ResourceRelativeRelationshipFactory.jclinitDone) {
        ResourceRelativeRelationshipFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResourceRelativeRelationshipFactory.jfields <- function(this) {
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
    invisible(NULL)
}
ResourceRelativeRelationshipFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResourceRelativeRelationshipFactory.jfields(this)
    invisible(this)
}
ResourceRelativeRelationshipFactory.jnew_0 <- function() { this <- JR.newObject(ResourceRelativeRelationshipFactory.jclass); ResourceRelativeRelationshipFactory.jinit_0(this); this }

ResourceRelativeRelationshipFactory.jvm_init_1 <- function(this, level) {
        JR.send(this, "jm_setInitialized_1", TRUE)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_init_1", ResourceRelativeRelationshipFactory.jvm_init_1)

ResourceRelativeRelationshipFactory.jvm_getResourceRelativeRelationshipList_1 <- function(this, resource) {
        listCanBeNull <- JR.send(this$hashtable, "jm_get_1", resource)
        if (is.null(listCanBeNull)) {
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
        }
        return(listCanBeNull)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_getResourceRelativeRelationshipList_1", ResourceRelativeRelationshipFactory.jvm_getResourceRelativeRelationshipList_1)

ResourceRelativeRelationshipFactory.jvm_addResourceRelativeRelationship_2 <- function(this, resource, hardPoint) {
        list <- JR.send(this, "jm_getResourceRelativeRelationshipList_1", resource)
        if (JR.same(list, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
            list <- BasicArrayListD.jnew_0()
        }
        JR.send(list, "jm_add_1", hardPoint)
        JR.send(this$hashtable, "jm_put_2", resource, list)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_addResourceRelativeRelationship_2", ResourceRelativeRelationshipFactory.jvm_addResourceRelativeRelationship_2)

ResourceRelativeRelationshipFactory.jvm_isLoadingLevel_1 <- function(this, level) {
        return(FALSE)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_isLoadingLevel_1", ResourceRelativeRelationshipFactory.jvm_isLoadingLevel_1)

ResourceRelativeRelationshipFactory.jvm_isFeature_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_isFeature_0", ResourceRelativeRelationshipFactory.jvm_isFeature_0)

ResourceRelativeRelationshipFactory.jvm_setInitialized_1 <- function(this, initialized) {
        this$initialized <- initialized
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_setInitialized_1", ResourceRelativeRelationshipFactory.jvm_setInitialized_1)

ResourceRelativeRelationshipFactory.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(ResourceRelativeRelationshipFactory.jclass, "jm_isInitialized_0", ResourceRelativeRelationshipFactory.jvm_isInitialized_0)



