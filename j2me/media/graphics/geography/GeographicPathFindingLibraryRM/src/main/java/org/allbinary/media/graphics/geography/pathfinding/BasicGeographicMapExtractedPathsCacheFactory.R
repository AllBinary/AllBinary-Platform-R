# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

BasicGeographicMapExtractedPathsCacheFactory.jclass <- JR.newClass("BasicGeographicMapExtractedPathsCacheFactory", function() BaseBasicArrayListCache.jclass, function() list(),
    list(maxConcurrentPaths = 0, maxPaths = 0), FALSE)
BasicGeographicMapExtractedPathsCacheFactory.jcell_instance <- NULL
BasicGeographicMapExtractedPathsCacheFactory.jclinitDone <- FALSE
BasicGeographicMapExtractedPathsCacheFactory.jclinit <- function() {
    if (!BasicGeographicMapExtractedPathsCacheFactory.jclinitDone) {
        BasicGeographicMapExtractedPathsCacheFactory.jclinitDone <<- TRUE
        BasicGeographicMapExtractedPathsCacheFactory.jcell_instance <<- BasicGeographicMapExtractedPathsCacheFactory.jnew_0()
    }
    invisible(NULL)
}
BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance <- function() { BasicGeographicMapExtractedPathsCacheFactory.jclinit(); BasicGeographicMapExtractedPathsCacheFactory.jcell_instance }
BasicGeographicMapExtractedPathsCacheFactory.jsetstatic_instance <- function(jvalue) { BasicGeographicMapExtractedPathsCacheFactory.jclinit(); BasicGeographicMapExtractedPathsCacheFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicGeographicMapExtractedPathsCacheFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGeographicMapExtractedPathsCacheFactory.jinit_0 <- function(this) {
    BaseBasicArrayListCache.jinit_0(this)
    BasicGeographicMapExtractedPathsCacheFactory.jfields(this)
    invisible(this)
}
BasicGeographicMapExtractedPathsCacheFactory.jnew_0 <- function() { this <- JR.newObject(BasicGeographicMapExtractedPathsCacheFactory.jclass); BasicGeographicMapExtractedPathsCacheFactory.jinit_0(this); this }

BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0 <- function() {
        return(BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance())
}

BasicGeographicMapExtractedPathsCacheFactory.jvm_init_2 <- function(this, maxConcurrentPaths, maxPaths) {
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
JR.defineMethod(BasicGeographicMapExtractedPathsCacheFactory.jclass, "jm_init_2", BasicGeographicMapExtractedPathsCacheFactory.jvm_init_2)

BasicGeographicMapExtractedPathsCacheFactory.jvm_getPaths_0 <- function(this) {
        if (JR.send(this$list, "jm_size_0") > 0) {
            return(JR.send(this$list, "jm_removeAt_1", 0))
        } else {
            return(BasicArrayListS.jnew_1(this$maxPaths))
        }
}
JR.defineMethod(BasicGeographicMapExtractedPathsCacheFactory.jclass, "jm_getPaths_0", BasicGeographicMapExtractedPathsCacheFactory.jvm_getPaths_0)

BasicGeographicMapExtractedPathsCacheFactory.jvm_release_1 <- function(this, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            JR.send(BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0(), "jm_release_1", JR.send(list, "jm_get_1", index))
                index <- JR.i32(index - 1)
            }
        }
        JR.send(list, "jm_clear_0")
        JR.send(this$list, "jm_add_1", list)
}
JR.defineMethod(BasicGeographicMapExtractedPathsCacheFactory.jclass, "jm_release_1", BasicGeographicMapExtractedPathsCacheFactory.jvm_release_1)



