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
# package org.allbinary.input.motion.button

TouchButtonFactory.jclass <- JR.newClass("TouchButtonFactory", function() JObject.jclass, function() list(),
    list(LIST = NULL, list = NULL, savedList = NULL, saved = FALSE), FALSE)
TouchButtonFactory.jcell_SINGLETON <- NULL
TouchButtonFactory.jclinitDone <- FALSE
TouchButtonFactory.jclinit <- function() {
    if (!TouchButtonFactory.jclinitDone) {
        TouchButtonFactory.jclinitDone <<- TRUE
        TouchButtonFactory.jcell_SINGLETON <<- TouchButtonFactory.jnew_0()
    }
    invisible(NULL)
}
TouchButtonFactory.jstatic_SINGLETON <- function() { TouchButtonFactory.jclinit(); TouchButtonFactory.jcell_SINGLETON }
TouchButtonFactory.jsetstatic_SINGLETON <- function(jvalue) { TouchButtonFactory.jclinit(); TouchButtonFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

TouchButtonFactory.jfields <- function(this) {
    this$LIST <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$list <- this$LIST
    this$savedList <- this$LIST
    this$saved <- FALSE
    invisible(NULL)
}

TouchButtonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonFactory.jfields(this)
    invisible(this)
}
TouchButtonFactory.jnew_0 <- function() { this <- JR.newObject(TouchButtonFactory.jclass); TouchButtonFactory.jinit_0(this); this }

TouchButtonFactory.jm_getInstance_0 <- function() {
        return(TouchButtonFactory.jstatic_SINGLETON())
}

TouchButtonFactory.jvm_defaultList_0 <- function(this) {
        this$list <- this$LIST
        JR.send(this, "jm_toggle_2", FALSE, this$LIST)
}
JR.defineMethod(TouchButtonFactory.jclass, "jm_defaultList_0", TouchButtonFactory.jvm_defaultList_0)

TouchButtonFactory.jvm_toggle_2 <- function(this, save, list) {
        if (!JR.same(list, JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))) {
            this$savedList <- list
            if (!this$saved) {
                this$list <- this$savedList
            }
        } else {
            if (save) {
                if (!this$saved) {
                    this$saved <- TRUE
                    this$savedList <- this$list
                    this$list <- this$LIST
                } else {
                    invisible(NULL)
                }
            } else {
                this$list <- this$savedList
                this$saved <- FALSE
            }
        }
}
JR.defineMethod(TouchButtonFactory.jclass, "jm_toggle_2", TouchButtonFactory.jvm_toggle_2)

TouchButtonFactory.jvm_setList_1 <- function(this, list) {
        if (is.null(list)) {
            JR.throw(Exception.jnew_1("Null List"))
        }
        this$list <- list
}
JR.defineMethod(TouchButtonFactory.jclass, "jm_setList_1", TouchButtonFactory.jvm_setList_1)

TouchButtonFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(TouchButtonFactory.jclass, "jm_getList_0", TouchButtonFactory.jvm_getList_0)



