# Generated Code Do Not Modify
# package org.allbinary

AndroidResources.jclass <- JR.newClass("AndroidResources", function() JObject.jclass, function() list(),
    list(drawable = NULL, id = NULL, layout = NULL, raw = NULL, string = NULL), FALSE)
AndroidResources.jcell_instance <- NULL
AndroidResources.jclinitDone <- FALSE
AndroidResources.jclinit <- function() {
    if (!AndroidResources.jclinitDone) {
        AndroidResources.jclinitDone <<- TRUE
        AndroidResources.jcell_instance <<- AndroidResources.jnew_0()
    }
    invisible(NULL)
}
AndroidResources.jstatic_instance <- function() { AndroidResources.jclinit(); AndroidResources.jcell_instance }
AndroidResources.jsetstatic_instance <- function(jvalue) { AndroidResources.jclinit(); AndroidResources.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidResources.jfields <- function(this) {
    this$drawable <- R_drawable.jnew_0()
    this$id <- R_id.jnew_0()
    this$layout <- R_layout.jnew_0()
    this$raw <- R_raw.jnew_0()
    this$string <- R_string.jnew_0()
    invisible(NULL)
}
AndroidResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidResources.jfields(this)
    invisible(this)
}
AndroidResources.jnew_0 <- function() { this <- JR.newObject(AndroidResources.jclass); AndroidResources.jinit_0(this); this }

AndroidResources.jm_getInstance_0 <- function() {
        return(AndroidResources.jstatic_instance())
}



