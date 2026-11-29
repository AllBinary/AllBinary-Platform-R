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
# package org.allbinary.input.automation.osgi

DesktopBundle.jclass <- JR.newClass("DesktopBundle", function() JObject.jclass, function() list(),
    list(bundle = NULL), FALSE)
DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME <- NULL
DesktopBundle.jclinitDone <- FALSE
DesktopBundle.jclinit <- function() {
    if (!DesktopBundle.jclinitDone) {
        DesktopBundle.jclinitDone <<- TRUE
        DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME <<- "org.knopflerfish.bundle.desktop"
    }
    invisible(NULL)
}
DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME <- function() { DesktopBundle.jclinit(); DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME }
DesktopBundle.jsetstatic_DESKTOP_SYMBOLIC_NAME <- function(jvalue) { DesktopBundle.jclinit(); DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME <<- jvalue; invisible(jvalue) }

DesktopBundle.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DesktopBundle.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DesktopBundle.jfields(this)
        bundleContext <- InputAutomationBundleActivator.jm_getBundleContext_0()
        if (!is.null(bundleContext)) {
            bundleArray <- JR.send(bundleContext, "jm_getBundles_0")
            {
                index <- 0
                while (index < JR.alength(bundleArray)) {
                bundle <- JR.aget(bundleArray, index)
                symbolicName <- JR.send(bundle, "jm_getSymbolicName_0")
                if (JR.compareTo(symbolicName, DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME()) == 0) {
                    this$bundle <- bundle
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            textJDialog <- BasicTextJDialog.jnew_1("BundlContext is Null")
            JR.send(textJDialog, "jm_setVisible_1", TRUE)
        }
    invisible(this)
}
DesktopBundle.jnew_0 <- function() { this <- JR.newObject(DesktopBundle.jclass); DesktopBundle.jinit_0(this); this }

DesktopBundle.jvm_start_0 <- function(this) {
        JR.send(this$bundle, "jm_start_0")
}
JR.defineMethod(DesktopBundle.jclass, "jm_start_0", DesktopBundle.jvm_start_0)



