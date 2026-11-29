# Generated Code Do Not Modify
# package javax.microedition.lcdui

NullCanvas.jclass <- JR.newClass("NullCanvas", function() Canvas.jclass, function() list(),
    list(), FALSE)
NullCanvas.jcell_NULL_CANVAS <- NULL
NullCanvas.jclinitDone <- FALSE
NullCanvas.jclinit <- function() {
    if (!NullCanvas.jclinitDone) {
        NullCanvas.jclinitDone <<- TRUE
        NullCanvas.jcell_NULL_CANVAS <<- NullCanvas.jnew_0()
    }
    invisible(NULL)
}
NullCanvas.jstatic_NULL_CANVAS <- function() { NullCanvas.jclinit(); NullCanvas.jcell_NULL_CANVAS }
NullCanvas.jsetstatic_NULL_CANVAS <- function(jvalue) { NullCanvas.jclinit(); NullCanvas.jcell_NULL_CANVAS <<- jvalue; invisible(jvalue) }

NullCanvas.jfields <- function(this) {
    invisible(NULL)
}

NullCanvas.jinit_0 <- function(this) {
    Canvas.jinit_0(this)
    NullCanvas.jfields(this)
    invisible(this)
}
NullCanvas.jnew_0 <- function() { this <- JR.newObject(NullCanvas.jclass); NullCanvas.jinit_0(this); this }

NullCanvas.jvm_setFullScreenMode_1 <- function(this, mode) {
}
JR.defineMethod(NullCanvas.jclass, "jm_setFullScreenMode_1", NullCanvas.jvm_setFullScreenMode_1)

NullCanvas.jvm_sizeChanged_2 <- function(this, w, h) {
}
JR.defineMethod(NullCanvas.jclass, "jm_sizeChanged_2", NullCanvas.jvm_sizeChanged_2)

NullCanvas.jvm_getCommandStack_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullCanvas.jclass, "jm_getCommandStack_0", NullCanvas.jvm_getCommandStack_0)

NullCanvas.jvm_isCommand_1 <- function(this, command) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullCanvas.jclass, "jm_isCommand_1", NullCanvas.jvm_isCommand_1)

NullCanvas.jvm_addCommand_1 <- function(this, command) {
}
JR.defineMethod(NullCanvas.jclass, "jm_addCommand_1", NullCanvas.jvm_addCommand_1)

NullCanvas.jvm_removeCommand_1 <- function(this, command) {
}
JR.defineMethod(NullCanvas.jclass, "jm_removeCommand_1", NullCanvas.jvm_removeCommand_1)

NullCanvas.jvm_removeAllCommands_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_removeAllCommands_0", NullCanvas.jvm_removeAllCommands_0)

NullCanvas.jvm_setCommandListener_1 <- function(this, l) {
}
JR.defineMethod(NullCanvas.jclass, "jm_setCommandListener_1", NullCanvas.jvm_setCommandListener_1)

NullCanvas.jvm_getCustomCommandListener_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullCanvas.jclass, "jm_getCustomCommandListener_0", NullCanvas.jvm_getCustomCommandListener_0)

NullCanvas.jvm_isPaused_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullCanvas.jclass, "jm_isPaused_0", NullCanvas.jvm_isPaused_0)

NullCanvas.jvm_removePauseCommand_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_removePauseCommand_0", NullCanvas.jvm_removePauseCommand_0)

NullCanvas.jvm_pause_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_pause_0", NullCanvas.jvm_pause_0)

NullCanvas.jvm_unPause_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_unPause_0", NullCanvas.jvm_unPause_0)

NullCanvas.jvm_process_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_process_0", NullCanvas.jvm_process_0)

NullCanvas.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(NullCanvas.jclass, "jm_paint_1", NullCanvas.jvm_paint_1)

NullCanvas.jvm_destroy_0 <- function(this) {
}
JR.defineMethod(NullCanvas.jclass, "jm_destroy_0", NullCanvas.jvm_destroy_0)

NullCanvas.jvm_setPaused_1 <- function(this, isPaused) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullCanvas.jclass, "jm_setPaused_1", NullCanvas.jvm_setPaused_1)

NullCanvas.jvm_pointerDragged_2 <- function(this, x, y) {
}
JR.defineMethod(NullCanvas.jclass, "jm_pointerDragged_2", NullCanvas.jvm_pointerDragged_2)

NullCanvas.jvm_pointerPressed_2 <- function(this, x, y) {
}
JR.defineMethod(NullCanvas.jclass, "jm_pointerPressed_2", NullCanvas.jvm_pointerPressed_2)

NullCanvas.jvm_pointerReleased_2 <- function(this, x, y) {
}
JR.defineMethod(NullCanvas.jclass, "jm_pointerReleased_2", NullCanvas.jvm_pointerReleased_2)



