# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

PoolTypeFactory.jclass <- JR.newClass("PoolTypeFactory", function() JObject.jclass, function() list(),
    list(VECTOR_POOL = NULL), FALSE)
PoolTypeFactory.jcell_instance <- NULL
PoolTypeFactory.jclinitDone <- FALSE
PoolTypeFactory.jclinit <- function() {
    if (!PoolTypeFactory.jclinitDone) {
        PoolTypeFactory.jclinitDone <<- TRUE
        PoolTypeFactory.jcell_instance <<- PoolTypeFactory.jnew_0()
    }
    invisible(NULL)
}
PoolTypeFactory.jstatic_instance <- function() { PoolTypeFactory.jclinit(); PoolTypeFactory.jcell_instance }
PoolTypeFactory.jsetstatic_instance <- function(jvalue) { PoolTypeFactory.jclinit(); PoolTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PoolTypeFactory.jfields <- function(this) {
    this$VECTOR_POOL <- PoolType.jnew_1(JR.get(CacheTypeFactory.jm_getInstance_0(), "NO_CACHE"))
    invisible(NULL)
}
PoolTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PoolTypeFactory.jfields(this)
    invisible(this)
}
PoolTypeFactory.jnew_0 <- function() { this <- JR.newObject(PoolTypeFactory.jclass); PoolTypeFactory.jinit_0(this); this }

PoolTypeFactory.jm_getInstance_0 <- function() {
        return(PoolTypeFactory.jstatic_instance())
}



