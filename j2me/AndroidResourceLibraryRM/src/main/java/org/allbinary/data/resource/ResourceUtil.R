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
# package org.allbinary.data.resource

#Android
ResourceUtil.jclass <- JR.newClass("ResourceUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, context = NULL, resources = NULL, hashMap = NULL), FALSE)
ResourceUtil.jcell_instance <- NULL
ResourceUtil.jclinitDone <- FALSE
ResourceUtil.jclinit <- function() {
    if (!ResourceUtil.jclinitDone) {
        ResourceUtil.jclinitDone <<- TRUE
        ResourceUtil.jcell_instance <<- ResourceUtil.jnew_0()
    }
    invisible(NULL)
}
ResourceUtil.jstatic_instance <- function() { ResourceUtil.jclinit(); ResourceUtil.jcell_instance }
ResourceUtil.jsetstatic_instance <- function(jvalue) { ResourceUtil.jclinit(); ResourceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ResourceUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$context <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    this$resources <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    this$hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}

ResourceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResourceUtil.jfields(this)
    invisible(this)
}
ResourceUtil.jnew_0 <- function() { this <- JR.newObject(ResourceUtil.jclass); ResourceUtil.jinit_0(this); this }

ResourceUtil.jm_getInstance_0 <- function() {
        return(ResourceUtil.jstatic_instance())
}

ResourceUtil.jvm_setLoadingPaths_2 <- function(this, path, ext) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED"), this, "setLoadingPaths")
}
JR.defineMethod(ResourceUtil.jclass, "jm_setLoadingPaths_2", ResourceUtil.jvm_setLoadingPaths_2)

ResourceUtil.jvm_getContext_0 <- function(this) {
        return(this$context)
}
JR.defineMethod(ResourceUtil.jclass, "jm_getContext_0", ResourceUtil.jvm_getContext_0)

ResourceUtil.jvm_setContextFromActivity_1 <- function(this, activity) {
        this$context <- activity
}
JR.defineMethod(ResourceUtil.jclass, "jm_setContextFromActivity_1", ResourceUtil.jvm_setContextFromActivity_1)

ResourceUtil.jvm_setContext_1 <- function(this, aContext) {
        this$context <- aContext
}
JR.defineMethod(ResourceUtil.jclass, "jm_setContext_1", ResourceUtil.jvm_setContext_1)

ResourceUtil.jvm_getResourceId_1 <- function(this, resource) {
        value <- JR.send(this$hashMap, "jm_get_1", resource)
        if (!JR.same(DebugFactory.jm_getInstance_0(), NoDebug.jm_getInstance_0())) {
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", resource), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", JR.toString(value))), this, "getResourceId")
        }
        return(value)
}
JR.defineMethod(ResourceUtil.jclass, "jm_getResourceId_1", ResourceUtil.jvm_getResourceId_1)

ResourceUtil.jvm_addResource_2 <- function(this, resource, value) {
        if (!JR.same(DebugFactory.jm_getInstance_0(), NoDebug.jm_getInstance_0())) {
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", resource), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", JR.toString(value))), this, "addResource")
            if (JR.send(this, "jm_containsDuplicate_2", resource, value)) {
                ForcedLogUtil.jm_log_2(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Found Duplicate Resource: "), "jm_append_1", resource)), this)
            }
        }
        JR.send(this$hashMap, "jm_put_2", resource, value)
}
JR.defineMethod(ResourceUtil.jclass, "jm_addResource_2", ResourceUtil.jvm_addResource_2)

ResourceUtil.jvm_containsDuplicate_2 <- function(this, resource, value) {
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", this$hashMap)
        {
            index <- JR.alength(objectArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            integer <- JR.send(this$hashMap, "jm_get_1", JR.aget(objectArray, index))
            if (!JR.same(resource, JR.aget(objectArray, index))) {
                if (!JR.same(value, integer)) {
                    if (JR.send(value, "jm_intValue_0") == JR.send(integer, "jm_intValue_0")) {
                        return(TRUE)
                    }
                }
            }
            }
        }
        return(FALSE)
}
JR.defineMethod(ResourceUtil.jclass, "jm_containsDuplicate_2", ResourceUtil.jvm_containsDuplicate_2)

ResourceUtil.jvm_setResources_1 <- function(this, resources) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Resource Loader: "), "jm_append_1", JR.className(resources))), this, "setResources")
        this$resources <- resources
}
JR.defineMethod(ResourceUtil.jclass, "jm_setResources_1", ResourceUtil.jvm_setResources_1)

ResourceUtil.jvm_getResourceAsStream_1 <- function(this, resource) {
        integer <- JR.send(this$hashMap, "jm_get_1", resource)
        id <- JR.send(integer, "jm_intValue_0")
        resources <- (this$resources)
        inputStream <- JR.send(resources, "jm_openRawResource_1", id)
        if (!is.null(inputStream)) {
            return(inputStream)
        }
        return(inputStream)
}
JR.defineMethod(ResourceUtil.jclass, "jm_getResourceAsStream_1", ResourceUtil.jvm_getResourceAsStream_1)



