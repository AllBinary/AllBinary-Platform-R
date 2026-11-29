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

NullKeyInputViewComposite.jclass <- JR.newClass("NullKeyInputViewComposite", function() JObject.jclass, function() list(KeyInputViewCompositeInterface.jclass),
    list(), FALSE)
NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE <- NULL
NullKeyInputViewComposite.jclinitDone <- FALSE
NullKeyInputViewComposite.jclinit <- function() {
    if (!NullKeyInputViewComposite.jclinitDone) {
        NullKeyInputViewComposite.jclinitDone <<- TRUE
        NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE <<- NullKeyInputViewComposite.jnew_0()
    }
    invisible(NULL)
}
NullKeyInputViewComposite.jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE <- function() { NullKeyInputViewComposite.jclinit(); NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE }
NullKeyInputViewComposite.jsetstatic_NULL_KEY_INPUT_VIEW_COMPOSITE <- function(jvalue) { NullKeyInputViewComposite.jclinit(); NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE <<- jvalue; invisible(jvalue) }

NullKeyInputViewComposite.jfields <- function(this) {
    invisible(NULL)
}
NullKeyInputViewComposite.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullKeyInputViewComposite.jfields(this)
    invisible(this)
}
NullKeyInputViewComposite.jnew_0 <- function() { this <- JR.newObject(NullKeyInputViewComposite.jclass); NullKeyInputViewComposite.jinit_0(this); this }

NullKeyInputViewComposite.jvm_setKeyInputView_1 <- function(this, keyInputView) {
}
JR.defineMethod(NullKeyInputViewComposite.jclass, "jm_setKeyInputView_1", NullKeyInputViewComposite.jvm_setKeyInputView_1)

NullKeyInputViewComposite.jvm_getRootView_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullKeyInputViewComposite.jclass, "jm_getRootView_0", NullKeyInputViewComposite.jvm_getRootView_0)

NullKeyInputViewComposite.jvm_getView_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullKeyInputViewComposite.jclass, "jm_getView_0", NullKeyInputViewComposite.jvm_getView_0)

NullKeyInputViewComposite.jvm_runOnUiThread_1 <- function(this, action) {
}
JR.defineMethod(NullKeyInputViewComposite.jclass, "jm_runOnUiThread_1", NullKeyInputViewComposite.jvm_runOnUiThread_1)



