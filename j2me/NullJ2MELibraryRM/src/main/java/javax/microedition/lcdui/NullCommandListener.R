# Generated Code Do Not Modify
# package javax.microedition.lcdui

NullCommandListener.jclass <- JR.newClass("NullCommandListener", function() JObject.jclass, function() list(CommandListener.jclass),
    list(), FALSE)
NullCommandListener.jcell_NULL_COMMAND_LISTENER <- NULL
NullCommandListener.jclinitDone <- FALSE
NullCommandListener.jclinit <- function() {
    if (!NullCommandListener.jclinitDone) {
        NullCommandListener.jclinitDone <<- TRUE
        NullCommandListener.jcell_NULL_COMMAND_LISTENER <<- NullCommandListener.jnew_0()
    }
    invisible(NULL)
}
NullCommandListener.jstatic_NULL_COMMAND_LISTENER <- function() { NullCommandListener.jclinit(); NullCommandListener.jcell_NULL_COMMAND_LISTENER }
NullCommandListener.jsetstatic_NULL_COMMAND_LISTENER <- function(jvalue) { NullCommandListener.jclinit(); NullCommandListener.jcell_NULL_COMMAND_LISTENER <<- jvalue; invisible(jvalue) }

NullCommandListener.jfields <- function(this) {
    invisible(NULL)
}
NullCommandListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullCommandListener.jfields(this)
    invisible(this)
}
NullCommandListener.jnew_0 <- function() { this <- JR.newObject(NullCommandListener.jclass); NullCommandListener.jinit_0(this); this }

NullCommandListener.jvm_commandAction_2 <- function(this, c, d) {
}
JR.defineMethod(NullCommandListener.jclass, "jm_commandAction_2", NullCommandListener.jvm_commandAction_2)



