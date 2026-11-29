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
# package org.allbinary.graphics.canvas.transition.progress

ProgressRunnable.jclass <- JR.newClass("ProgressRunnable", function() ARunnable.jclass, function() list(),
    list(midletActivity = NULL, progressCanvas = NULL), FALSE)
ProgressRunnable.jclinitDone <- FALSE
ProgressRunnable.jclinit <- function() {
    if (!ProgressRunnable.jclinitDone) {
        ProgressRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProgressRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ProgressRunnable.jinit_2 <- function(this, midletActivity, progressCanvas) {
    ARunnable.jinit_0(this)
    ProgressRunnable.jfields(this)
        midletActivity2 <- midletActivity
        this$midletActivity <- midletActivity2
        this$progressCanvas <- progressCanvas
    invisible(this)
}
ProgressRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ProgressRunnable.jclass); ProgressRunnable.jinit_2(this, jp1, jp2); this }

ProgressRunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(ProgressRunnable.jclass, "jm_run_0", ProgressRunnable.jvm_run_0)



