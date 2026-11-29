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

#J2SE - J2ME
ResourceUtil.jclass <- JR.newClass("ResourceUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ResourceUtil.jcell_classLoader <- NULL
ResourceUtil.jcell_instance <- NULL
ResourceUtil.jclinitDone <- FALSE
ResourceUtil.jclinit <- function() {
    if (!ResourceUtil.jclinitDone) {
        ResourceUtil.jclinitDone <<- TRUE
        ResourceUtil.jcell_classLoader <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        ResourceUtil.jcell_instance <<- ResourceUtil.jnew_0()
    }
    invisible(NULL)
}
ResourceUtil.jstatic_classLoader <- function() { ResourceUtil.jclinit(); ResourceUtil.jcell_classLoader }
ResourceUtil.jsetstatic_classLoader <- function(jvalue) { ResourceUtil.jclinit(); ResourceUtil.jcell_classLoader <<- jvalue; invisible(jvalue) }
ResourceUtil.jstatic_instance <- function() { ResourceUtil.jclinit(); ResourceUtil.jcell_instance }
ResourceUtil.jsetstatic_instance <- function(jvalue) { ResourceUtil.jclinit(); ResourceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ResourceUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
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

ResourceUtil.jvm_setClassLoader_1 <- function(this, classLoader) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Resource Loader: "), "jm_append_1", JR.className(classLoader))), this, "setClassLoader")
        ResourceUtil.jsetstatic_classLoader(classLoader)
}
JR.defineMethod(ResourceUtil.jclass, "jm_setClassLoader_1", ResourceUtil.jvm_setClassLoader_1)

ResourceUtil.jvm_getResourceAsStream_1 <- function(this, resource) {
        inputStream <- JR.send(this, "jm_getResourceAsStreamAtStart_2", resource, 2)
        if (is.null(inputStream)) {
            inputStream <- JR.send(this, "jm_getResourceAsStreamAtStart_2", resource, 1)
            if (is.null(inputStream)) {
                JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Unable to obtain: "), "jm_append_1", resource))))
            }
        }
        return(inputStream)
}
JR.defineMethod(ResourceUtil.jclass, "jm_getResourceAsStream_1", ResourceUtil.jvm_getResourceAsStream_1)

ResourceUtil.jvm_getResourceAsStreamAtStart_2 <- function(this, resource, startIndex) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        index <- JR.indexOf(resource, JR.get(commonSeps, "COLON"))
        resourcePath <- JR.substring(resource, JR.i32(index + startIndex))
        inputStream <- JR.send(JR.className(resource), "jm_getResourceAsStream_1", resourcePath)
        if (!is.null(inputStream)) {
            return(inputStream)
        }
        classLoader <- ResourceUtil.jstatic_classLoader()
        inputStream <- JR.send(classLoader, "jm_getResourceAsStream_1", resourcePath)
        if (!is.null(inputStream)) {
            return(inputStream)
        }
        inputStream <- JR.send(JR.send(Thread.jm_currentThread_0(), "jm_getContextClassLoader_0"), "jm_getResourceAsStream_1", resourcePath)
        if (!is.null(inputStream)) {
            return(inputStream)
        }
        return(inputStream)
}
JR.defineMethod(ResourceUtil.jclass, "jm_getResourceAsStreamAtStart_2", ResourceUtil.jvm_getResourceAsStreamAtStart_2)

ResourceUtil.jvm_addResource_2 <- function(this, resource, value) {
}
JR.defineMethod(ResourceUtil.jclass, "jm_addResource_2", ResourceUtil.jvm_addResource_2)



