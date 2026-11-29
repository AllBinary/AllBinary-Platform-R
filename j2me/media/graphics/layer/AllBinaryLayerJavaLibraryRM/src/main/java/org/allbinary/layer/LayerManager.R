# Generated Code Do Not Modify
# package org.allbinary.layer

LayerManager.jclass <- JR.newClass("LayerManager", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, systemWrapper = NULL, tsUtil = NULL, layerManagerLogging = NULL, list = NULL, anyType = NULL), FALSE)
LayerManager.jclinitDone <- FALSE
LayerManager.jclinit <- function() {
    if (!LayerManager.jclinitDone) {
        LayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerManager.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$systemWrapper <- ABSystemWrapper.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
    this$list <- BasicArrayListD.jnew_0()
    this$anyType <- SynchObject.jnew_0()
    invisible(NULL)
}

LayerManager.jinit_1 <- function(this, layerManagerLogging) {
    JObject.jinit_0(this)
    LayerManager.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$layerManagerLogging <- layerManagerLogging
    invisible(this)
}
LayerManager.jnew_1 <- function(jp1) { this <- JR.newObject(LayerManager.jclass); LayerManager.jinit_1(this, jp1); this }

LayerManager.jvm_contains_1 <- function(this, layerInterface) {
        return(JR.send(this$list, "jm_contains_1", layerInterface))
}
JR.defineMethod(LayerManager.jclass, "jm_contains_1", LayerManager.jvm_contains_1)

LayerManager.jvm_update_1 <- function(this, layerInterface) {
        had <- JR.send(this$list, "jm_remove_1", layerInterface)
        if (had) {
            nextLayerInterface <- NULL
            size <- JR.send(this$list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                nextLayerInterface <- JR.send(this$list, "jm_get_1", index)
                if (JR.send(layerInterface, "jm_getZP_0") > JR.send(nextLayerInterface, "jm_getZP_0")) {
                    JR.send(this$list, "jm_addAt_2", index, layerInterface)
                    return(invisible(NULL))
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this$list, "jm_add_1", layerInterface)
        }
}
JR.defineMethod(LayerManager.jclass, "jm_update_1", LayerManager.jvm_update_1)

LayerManager.jvm_insert_1 <- function(this, layerInterface) {
        nextLayerInterface <- NULL
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextLayerInterface <- JR.send(this$list, "jm_get_1", index)
            if (JR.send(layerInterface, "jm_getZP_0") > JR.send(nextLayerInterface, "jm_getZP_0")) {
                JR.send(this, "jm_appendAt_2", layerInterface, index)
                return(invisible(NULL))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_append_1", layerInterface)
}
JR.defineMethod(LayerManager.jclass, "jm_insert_1", LayerManager.jvm_insert_1)

LayerManager.jvm_append_1 <- function(this, layerInterface) {
        JR.send(this$layerManagerLogging, "jm_append_1", layerInterface)
        JR.send(this$list, "jm_add_1", layerInterface)
}
JR.defineMethod(LayerManager.jclass, "jm_append_1", LayerManager.jvm_append_1)

LayerManager.jvm_appendAt_2 <- function(this, layerInterface, index) {
        JR.send(this$layerManagerLogging, "jm_appendAt_2", layerInterface, index)
        JR.send(this$list, "jm_addAt_2", index, layerInterface)
}
JR.defineMethod(LayerManager.jclass, "jm_appendAt_2", LayerManager.jvm_appendAt_2)

LayerManager.jvm_remove_1 <- function(this, layerInterface) {
        {
            JR.send(this$layerManagerLogging, "jm_remove_1", layerInterface)
            result <- JR.send(this$list, "jm_remove_1", layerInterface)
            JR.send(this$layerManagerLogging, "jm_removeResult_3", this, layerInterface, result)
        }
}
JR.defineMethod(LayerManager.jclass, "jm_remove_1", LayerManager.jvm_remove_1)

LayerManager.jvm_getLayerAt_1 <- function(this, index) {
        return(JR.aget(JR.get(this$list, "objectArray"), index))
}
JR.defineMethod(LayerManager.jclass, "jm_getLayerAt_1", LayerManager.jvm_getLayerAt_1)

LayerManager.jvm_getSize_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(LayerManager.jclass, "jm_getSize_0", LayerManager.jvm_getSize_0)

LayerManager.jvm_cleanup_0 <- function(this) {
        {
            JR.send(this$list, "jm_clear_0")
            JR.send(this$layerManagerLogging, "jm_clear_0")
            JR.send(this$tsUtil, "jm_gc_0")
            JR.send(this$tsUtil, "jm_gc_0")
        }
}
JR.defineMethod(LayerManager.jclass, "jm_cleanup_0", LayerManager.jvm_cleanup_0)

LayerManager.jvm_paint_3 <- function(this, g, x, y) {
        {
            comp <- NULL
            {
                index <- JR.send(this$list, "jm_size_0")
                while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                comp <- JR.aget(JR.get(this$list, "objectArray"), index)
                if (!is.null(comp) && JR.send(comp, "jm_isVisible_0")) {
                    JR.send(comp, "jm_paint_1", g)
                }
                }
            }
        }
}
JR.defineMethod(LayerManager.jclass, "jm_paint_3", LayerManager.jvm_paint_3)



