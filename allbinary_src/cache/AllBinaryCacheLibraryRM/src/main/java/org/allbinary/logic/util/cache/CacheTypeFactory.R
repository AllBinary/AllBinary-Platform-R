# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

CacheTypeFactory.jclass <- JR.newClass("CacheTypeFactory", function() JObject.jclass, function() list(),
    list(NO_CACHE = NULL, CACHE = NULL, SET = NULL, CACHE_VECTOR = NULL), FALSE)
CacheTypeFactory.jcell_instance <- NULL
CacheTypeFactory.jclinitDone <- FALSE
CacheTypeFactory.jclinit <- function() {
    if (!CacheTypeFactory.jclinitDone) {
        CacheTypeFactory.jclinitDone <<- TRUE
        CacheTypeFactory.jcell_instance <<- CacheTypeFactory.jnew_0()
    }
    invisible(NULL)
}
CacheTypeFactory.jstatic_instance <- function() { CacheTypeFactory.jclinit(); CacheTypeFactory.jcell_instance }
CacheTypeFactory.jsetstatic_instance <- function(jvalue) { CacheTypeFactory.jclinit(); CacheTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CacheTypeFactory.jfields <- function(this) {
    this$NO_CACHE <- CacheType.jnew_2(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$CACHE <- CacheType.jnew_2(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$SET <- CacheType.jnew_2(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), "Set")
    this$CACHE_VECTOR <- CacheType.jnew_2(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    invisible(NULL)
}
CacheTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CacheTypeFactory.jfields(this)
    invisible(this)
}
CacheTypeFactory.jnew_0 <- function() { this <- JR.newObject(CacheTypeFactory.jclass); CacheTypeFactory.jinit_0(this); this }

CacheTypeFactory.jm_getInstance_0 <- function() {
        return(CacheTypeFactory.jstatic_instance())
}



