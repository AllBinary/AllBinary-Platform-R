# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop

PlacedLayerFactory.jclass <- JR.newClass("PlacedLayerFactory", function() JObject.jclass, function() list(),
    list(list = NULL, basicArrayListUtil = NULL), FALSE)
PlacedLayerFactory.jcell_instance <- NULL
PlacedLayerFactory.jclinitDone <- FALSE
PlacedLayerFactory.jclinit <- function() {
    if (!PlacedLayerFactory.jclinitDone) {
        PlacedLayerFactory.jclinitDone <<- TRUE
        PlacedLayerFactory.jcell_instance <<- PlacedLayerFactory.jnew_0()
    }
    invisible(NULL)
}
PlacedLayerFactory.jstatic_instance <- function() { PlacedLayerFactory.jclinit(); PlacedLayerFactory.jcell_instance }
PlacedLayerFactory.jsetstatic_instance <- function(jvalue) { PlacedLayerFactory.jclinit(); PlacedLayerFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PlacedLayerFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

PlacedLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlacedLayerFactory.jfields(this)
    invisible(this)
}
PlacedLayerFactory.jnew_0 <- function() { this <- JR.newObject(PlacedLayerFactory.jclass); PlacedLayerFactory.jinit_0(this); this }

PlacedLayerFactory.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(PlacedLayerFactory.jclass, "jm_clear_0", PlacedLayerFactory.jvm_clear_0)

PlacedLayerFactory.jm_getInstance_0 <- function() {
        return(PlacedLayerFactory.jstatic_instance())
}

PlacedLayerFactory.jvm_getSize_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(PlacedLayerFactory.jclass, "jm_getSize_0", PlacedLayerFactory.jvm_getSize_0)

PlacedLayerFactory.jvm_getRandomInstance_0 <- function(this) {
        return(JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$list))
}
JR.defineMethod(PlacedLayerFactory.jclass, "jm_getRandomInstance_0", PlacedLayerFactory.jvm_getRandomInstance_0)

PlacedLayerFactory.jvm_add_1 <- function(this, layerInterfaceFactoryInterface) {
        JR.send(this$list, "jm_add_1", layerInterfaceFactoryInterface)
}
JR.defineMethod(PlacedLayerFactory.jclass, "jm_add_1", PlacedLayerFactory.jvm_add_1)



