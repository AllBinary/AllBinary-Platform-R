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
# package org.allbinary.media.graphics.geography.pathfinding

PathCacheFactory.jclass <- JR.newClass("PathCacheFactory", function() JObject.jclass, function() list(),
    list(basicArrayListUtil = NULL, hashtable = NULL), FALSE)
PathCacheFactory.jcell_pathFactory <- NULL
PathCacheFactory.jclinitDone <- FALSE
PathCacheFactory.jclinit <- function() {
    if (!PathCacheFactory.jclinitDone) {
        PathCacheFactory.jclinitDone <<- TRUE
        PathCacheFactory.jcell_pathFactory <<- PathCacheFactory.jnew_0()
    }
    invisible(NULL)
}
PathCacheFactory.jstatic_pathFactory <- function() { PathCacheFactory.jclinit(); PathCacheFactory.jcell_pathFactory }
PathCacheFactory.jsetstatic_pathFactory <- function(jvalue) { PathCacheFactory.jclinit(); PathCacheFactory.jcell_pathFactory <<- jvalue; invisible(jvalue) }

PathCacheFactory.jfields <- function(this) {
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}

PathCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathCacheFactory.jfields(this)
    invisible(this)
}
PathCacheFactory.jnew_0 <- function() { this <- JR.newObject(PathCacheFactory.jclass); PathCacheFactory.jinit_0(this); this }

PathCacheFactory.jm_getInstance_0 <- function() {
        return(PathCacheFactory.jstatic_pathFactory())
}

PathCacheFactory.jvm_getSize_0 <- function(this) {
        return(JR.send(this$hashtable, "jm_size_0"))
}
JR.defineMethod(PathCacheFactory.jclass, "jm_getSize_0", PathCacheFactory.jvm_getSize_0)

PathCacheFactory.jvm_add_2 <- function(this, pathId, list) {
        JR.send(this$hashtable, "jm_put_2", pathId, list)
}
JR.defineMethod(PathCacheFactory.jclass, "jm_add_2", PathCacheFactory.jvm_add_2)

PathCacheFactory.jvm_remove_1 <- function(this, pathId) {
        JR.send(this$hashtable, "jm_remove_1", pathId)
}
JR.defineMethod(PathCacheFactory.jclass, "jm_remove_1", PathCacheFactory.jvm_remove_1)

PathCacheFactory.jvm_removeAll_0 <- function(this) {
        JR.send(this$hashtable, "jm_clear_0")
        if (JR.send(this$hashtable, "jm_size_0") > 0) {
            JR.throw(Exception.jnew_1("Did not clear"))
        }
}
JR.defineMethod(PathCacheFactory.jclass, "jm_removeAll_0", PathCacheFactory.jvm_removeAll_0)

PathCacheFactory.jvm_getOrCreate_1 <- function(this, pathIdInteger) {
        listCanBeNull <- JR.send(this$hashtable, "jm_get_1", pathIdInteger)
        if (is.null(listCanBeNull)) {
            listCanBeNull <- JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0")
        }
        return(listCanBeNull)
}
JR.defineMethod(PathCacheFactory.jclass, "jm_getOrCreate_1", PathCacheFactory.jvm_getOrCreate_1)



