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

ResourceLoadingLevel.jclass <- JR.newClass("ResourceLoadingLevel", function() JObject.jclass, function() list(),
    list(name = NULL, level = 0), FALSE)
ResourceLoadingLevel.jclinitDone <- FALSE
ResourceLoadingLevel.jclinit <- function() {
    if (!ResourceLoadingLevel.jclinitDone) {
        ResourceLoadingLevel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResourceLoadingLevel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ResourceLoadingLevel.jinit_2 <- function(this, name, level) {
    JObject.jinit_0(this)
    ResourceLoadingLevel.jfields(this)
        this$name <- name
        this$level <- level
    invisible(this)
}
ResourceLoadingLevel.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ResourceLoadingLevel.jclass); ResourceLoadingLevel.jinit_2(this, jp1, jp2); this }

ResourceLoadingLevel.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(ResourceLoadingLevel.jclass, "jm_getLevel_0", ResourceLoadingLevel.jvm_getLevel_0)

ResourceLoadingLevel.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ResourceLoadingLevel.jclass, "jm_getName_0", ResourceLoadingLevel.jvm_getName_0)



