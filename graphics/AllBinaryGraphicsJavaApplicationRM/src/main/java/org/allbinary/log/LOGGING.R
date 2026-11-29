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
# package org.allbinary.log

LOGGING.jclass <- JR.newClass("LOGGING", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
LOGGING.jcell_logging <- NULL
LOGGING.jcell_GRAPHICSPAINT <- NULL
LOGGING.jcell_GRAPHICSCREATION <- NULL
LOGGING.jcell_GRAPHICSDELETION <- NULL
LOGGING.jcell_LOADINGERROR <- NULL
LOGGING.jcell_MENUEVENT <- NULL
LOGGING.jcell_MOUSEEVENT <- NULL
LOGGING.jcell_KEYEVENT <- NULL
LOGGING.jcell_ACTIONEVENT <- NULL
LOGGING.jcell_ADJUSTMENTEVENT <- NULL
LOGGING.jcell_COMPONENTEVENT <- NULL
LOGGING.jcell_CONTAINEREVENT <- NULL
LOGGING.jcell_FOCUSEVENT <- NULL
LOGGING.jcell_HIERARCHYEVENT <- NULL
LOGGING.jcell_INPUTEVENT <- NULL
LOGGING.jcell_INVOCATIONEVENT <- NULL
LOGGING.jcell_ITEMEVENT <- NULL
LOGGING.jcell_PAINTEVENT <- NULL
LOGGING.jcell_TEXTEVENT <- NULL
LOGGING.jcell_WINDOWEVENT <- NULL
LOGGING.jclinitDone <- FALSE
LOGGING.jclinit <- function() {
    if (!LOGGING.jclinitDone) {
        LOGGING.jclinitDone <<- TRUE
        LOGGING.jcell_logging <<- BasicArrayListD.jnew_0()
        LOGGING.jcell_GRAPHICSPAINT <<- LOGGING.jnew_1("Graphics Paint")
        LOGGING.jcell_GRAPHICSCREATION <<- LOGGING.jnew_1("Graphics Creation")
        LOGGING.jcell_GRAPHICSDELETION <<- LOGGING.jnew_1("Graphics Deletion")
        LOGGING.jcell_LOADINGERROR <<- LOGGING.jnew_1("Loading Error")
        LOGGING.jcell_MENUEVENT <<- LOGGING.jnew_1("Menu Action Event")
        LOGGING.jcell_MOUSEEVENT <<- LOGGING.jnew_1("Mouse Action Event")
        LOGGING.jcell_KEYEVENT <<- LOGGING.jnew_1("Keyboard Action Event")
        LOGGING.jcell_ACTIONEVENT <<- LOGGING.jnew_1("Action Event")
        LOGGING.jcell_ADJUSTMENTEVENT <<- LOGGING.jnew_1("Adjustment Action Event")
        LOGGING.jcell_COMPONENTEVENT <<- LOGGING.jnew_1("Component Action Event")
        LOGGING.jcell_CONTAINEREVENT <<- LOGGING.jnew_1("Container Action Event")
        LOGGING.jcell_FOCUSEVENT <<- LOGGING.jnew_1("Focus Action Event")
        LOGGING.jcell_HIERARCHYEVENT <<- LOGGING.jnew_1("Hierarchy Action Event")
        LOGGING.jcell_INPUTEVENT <<- LOGGING.jnew_1("Input Action Event")
        LOGGING.jcell_INVOCATIONEVENT <<- LOGGING.jnew_1("Invocation Action Event")
        LOGGING.jcell_ITEMEVENT <<- LOGGING.jnew_1("Item Action Event")
        LOGGING.jcell_PAINTEVENT <<- LOGGING.jnew_1("Paint Action Event")
        LOGGING.jcell_TEXTEVENT <<- LOGGING.jnew_1("Text Action Event")
        LOGGING.jcell_WINDOWEVENT <<- LOGGING.jnew_1("Window Action Event")
    }
    invisible(NULL)
}
LOGGING.jstatic_logging <- function() { LOGGING.jclinit(); LOGGING.jcell_logging }
LOGGING.jsetstatic_logging <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_logging <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_GRAPHICSPAINT <- function() { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSPAINT }
LOGGING.jsetstatic_GRAPHICSPAINT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSPAINT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_GRAPHICSCREATION <- function() { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSCREATION }
LOGGING.jsetstatic_GRAPHICSCREATION <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSCREATION <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_GRAPHICSDELETION <- function() { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSDELETION }
LOGGING.jsetstatic_GRAPHICSDELETION <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_GRAPHICSDELETION <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_LOADINGERROR <- function() { LOGGING.jclinit(); LOGGING.jcell_LOADINGERROR }
LOGGING.jsetstatic_LOADINGERROR <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_LOADINGERROR <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_MENUEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_MENUEVENT }
LOGGING.jsetstatic_MENUEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_MENUEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_MOUSEEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_MOUSEEVENT }
LOGGING.jsetstatic_MOUSEEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_MOUSEEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_KEYEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_KEYEVENT }
LOGGING.jsetstatic_KEYEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_KEYEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_ACTIONEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_ACTIONEVENT }
LOGGING.jsetstatic_ACTIONEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_ACTIONEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_ADJUSTMENTEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_ADJUSTMENTEVENT }
LOGGING.jsetstatic_ADJUSTMENTEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_ADJUSTMENTEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_COMPONENTEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_COMPONENTEVENT }
LOGGING.jsetstatic_COMPONENTEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_COMPONENTEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_CONTAINEREVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_CONTAINEREVENT }
LOGGING.jsetstatic_CONTAINEREVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_CONTAINEREVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_FOCUSEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_FOCUSEVENT }
LOGGING.jsetstatic_FOCUSEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_FOCUSEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_HIERARCHYEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_HIERARCHYEVENT }
LOGGING.jsetstatic_HIERARCHYEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_HIERARCHYEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_INPUTEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_INPUTEVENT }
LOGGING.jsetstatic_INPUTEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_INPUTEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_INVOCATIONEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_INVOCATIONEVENT }
LOGGING.jsetstatic_INVOCATIONEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_INVOCATIONEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_ITEMEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_ITEMEVENT }
LOGGING.jsetstatic_ITEMEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_ITEMEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_PAINTEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_PAINTEVENT }
LOGGING.jsetstatic_PAINTEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_PAINTEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_TEXTEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_TEXTEVENT }
LOGGING.jsetstatic_TEXTEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_TEXTEVENT <<- jvalue; invisible(jvalue) }
LOGGING.jstatic_WINDOWEVENT <- function() { LOGGING.jclinit(); LOGGING.jcell_WINDOWEVENT }
LOGGING.jsetstatic_WINDOWEVENT <- function(jvalue) { LOGGING.jclinit(); LOGGING.jcell_WINDOWEVENT <<- jvalue; invisible(jvalue) }

LOGGING.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LOGGING.jinit_1 <- function(this, value) {
    JObject.jinit_0(this)
    LOGGING.jfields(this)
        this$name <- value
        JR.send(LOGGING.jstatic_logging(), "jm_add_1", value)
    invisible(this)
}
LOGGING.jnew_1 <- function(jp1) { this <- JR.newObject(LOGGING.jclass); LOGGING.jinit_1(this, jp1); this }

LOGGING.jm_contains_1 <- function(logType) {
        return(JR.send(LOGGING.jstatic_logging(), "jm_contains_1", JR.toString(logType)))
}

LOGGING.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(LOGGING.jclass, "jm_toString_0", LOGGING.jvm_toString_0)



