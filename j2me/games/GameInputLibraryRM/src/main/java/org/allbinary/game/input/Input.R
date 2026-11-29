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
# package org.allbinary.game.input

Input.jclass <- JR.newClass("Input", function() JObject.jclass, function() list(),
    list(id = 0, name = NULL), FALSE)
Input.jclinitDone <- FALSE
Input.jclinit <- function() {
    if (!Input.jclinitDone) {
        Input.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Input.jfields <- function(this) {
    invisible(NULL)
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

Input.jinit_2 <- function(this, id, name) {
    JObject.jinit_0(this)
    Input.jfields(this)
        JR.send(this, "jm_setId_1", id)
        JR.send(this, "jm_setName_1", name)
    invisible(this)
}
Input.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Input.jclass); Input.jinit_2(this, jp1, jp2); this }

Input.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(Input.jclass, "jm_getId_0", Input.jvm_getId_0)

Input.jvm_setId_1 <- function(this, key) {
        this$id <- key
}
JR.defineMethod(Input.jclass, "jm_setId_1", Input.jvm_setId_1)

Input.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Input.jclass, "jm_getName_0", Input.jvm_getName_0)

Input.jvm_setName_1 <- function(this, keyName) {
        this$name <- keyName
}
JR.defineMethod(Input.jclass, "jm_setName_1", Input.jvm_setName_1)

Input.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Name: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Id: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getId_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Input.jclass, "jm_toString_0", Input.jvm_toString_0)



