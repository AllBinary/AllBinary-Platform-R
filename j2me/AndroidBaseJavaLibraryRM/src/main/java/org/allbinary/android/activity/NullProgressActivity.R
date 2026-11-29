# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android.activity

NullProgressActivity.jclass <- JR.newClass("NullProgressActivity", function() JObject.jclass, function() list(ProgressActivityInterface.jclass),
    list(), FALSE)
NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY <- NULL
NullProgressActivity.jclinitDone <- FALSE
NullProgressActivity.jclinit <- function() {
    if (!NullProgressActivity.jclinitDone) {
        NullProgressActivity.jclinitDone <<- TRUE
        NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY <<- NullProgressActivity.jnew_0()
    }
    invisible(NULL)
}
NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY <- function() { NullProgressActivity.jclinit(); NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY }
NullProgressActivity.jsetstatic_NULL_PROGRESS_ACTIVITY <- function(jvalue) { NullProgressActivity.jclinit(); NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY <<- jvalue; invisible(jvalue) }

NullProgressActivity.jfields <- function(this) {
    invisible(NULL)
}
NullProgressActivity.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullProgressActivity.jfields(this)
    invisible(this)
}
NullProgressActivity.jnew_0 <- function() { this <- JR.newObject(NullProgressActivity.jclass); NullProgressActivity.jinit_0(this); this }

NullProgressActivity.jvm_runOnUiThread_1 <- function(this, action) {
}
JR.defineMethod(NullProgressActivity.jclass, "jm_runOnUiThread_1", NullProgressActivity.jvm_runOnUiThread_1)

NullProgressActivity.jvm_onDismissTitleProgressBar_0 <- function(this) {
}
JR.defineMethod(NullProgressActivity.jclass, "jm_onDismissTitleProgressBar_0", NullProgressActivity.jvm_onDismissTitleProgressBar_0)

NullProgressActivity.jvm_onShowTitleProgressBar_2 <- function(this, value, indeterminate) {
}
JR.defineMethod(NullProgressActivity.jclass, "jm_onShowTitleProgressBar_2", NullProgressActivity.jvm_onShowTitleProgressBar_2)

NullProgressActivity.jvm_onTitleProgressBarSetProgress_1 <- function(this, value) {
}
JR.defineMethod(NullProgressActivity.jclass, "jm_onTitleProgressBarSetProgress_1", NullProgressActivity.jvm_onTitleProgressBarSetProgress_1)



