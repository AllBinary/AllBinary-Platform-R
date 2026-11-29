# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

BasicGeographicMapExtractedPathCacheFactory.jclass <- JR.newClass("BasicGeographicMapExtractedPathCacheFactory", function() BaseBasicArrayListCache.jclass, function() list(),
    list(maxConcurrentPaths = 0, maxPaths = 0), FALSE)
BasicGeographicMapExtractedPathCacheFactory.jcell_instance <- NULL
BasicGeographicMapExtractedPathCacheFactory.jclinitDone <- FALSE
BasicGeographicMapExtractedPathCacheFactory.jclinit <- function() {
    if (!BasicGeographicMapExtractedPathCacheFactory.jclinitDone) {
        BasicGeographicMapExtractedPathCacheFactory.jclinitDone <<- TRUE
        BasicGeographicMapExtractedPathCacheFactory.jcell_instance <<- BasicGeographicMapExtractedPathCacheFactory.jnew_0()
    }
    invisible(NULL)
}
BasicGeographicMapExtractedPathCacheFactory.jstatic_instance <- function() { BasicGeographicMapExtractedPathCacheFactory.jclinit(); BasicGeographicMapExtractedPathCacheFactory.jcell_instance }
BasicGeographicMapExtractedPathCacheFactory.jsetstatic_instance <- function(jvalue) { BasicGeographicMapExtractedPathCacheFactory.jclinit(); BasicGeographicMapExtractedPathCacheFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicGeographicMapExtractedPathCacheFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGeographicMapExtractedPathCacheFactory.jinit_0 <- function(this) {
    BaseBasicArrayListCache.jinit_0(this)
    BasicGeographicMapExtractedPathCacheFactory.jfields(this)
    invisible(this)
}
BasicGeographicMapExtractedPathCacheFactory.jnew_0 <- function() { this <- JR.newObject(BasicGeographicMapExtractedPathCacheFactory.jclass); BasicGeographicMapExtractedPathCacheFactory.jinit_0(this); this }

BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0 <- function() {
        return(BasicGeographicMapExtractedPathCacheFactory.jstatic_instance())
}

BasicGeographicMapExtractedPathCacheFactory.jvm_init_2 <- function(this, maxConcurrentPaths, maxPaths) {
        if (maxConcurrentPaths != this$maxConcurrentPaths) {
            {
                index <- maxConcurrentPaths
                while (index >= this$maxConcurrentPaths) {
                JR.send(this$list, "jm_add_1", BasicArrayListS.jnew_1(maxPaths))
                    index <- JR.i32(index - 1)
                }
            }
            this$maxConcurrentPaths <- maxConcurrentPaths
        }
        this$maxPaths <- maxPaths
}
JR.defineMethod(BasicGeographicMapExtractedPathCacheFactory.jclass, "jm_init_2", BasicGeographicMapExtractedPathCacheFactory.jvm_init_2)

BasicGeographicMapExtractedPathCacheFactory.jvm_getPath_0 <- function(this) {
        if (JR.send(this$list, "jm_size_0") > 0) {
            return(JR.send(this$list, "jm_removeAt_1", 0))
        } else {
            return(BasicArrayListS.jnew_1(this$maxPaths))
        }
}
JR.defineMethod(BasicGeographicMapExtractedPathCacheFactory.jclass, "jm_getPath_0", BasicGeographicMapExtractedPathCacheFactory.jvm_getPath_0)

BasicGeographicMapExtractedPathCacheFactory.jvm_release_1 <- function(this, list) {
        JR.send(list, "jm_clear_0")
        JR.send(this$list, "jm_add_1", list)
}
JR.defineMethod(BasicGeographicMapExtractedPathCacheFactory.jclass, "jm_release_1", BasicGeographicMapExtractedPathCacheFactory.jvm_release_1)



