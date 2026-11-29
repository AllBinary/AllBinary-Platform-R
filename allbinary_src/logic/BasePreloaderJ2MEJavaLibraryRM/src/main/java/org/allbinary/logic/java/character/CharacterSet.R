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
# package org.allbinary.logic.java.character

#import java.nio.charset.Charset;
CharacterSet.jclass <- JR.newClass("CharacterSet", function() JObject.jclass, function() list(),
    list(), FALSE)
CharacterSet.jclinitDone <- FALSE
CharacterSet.jclinit <- function() {
    if (!CharacterSet.jclinitDone) {
        CharacterSet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CharacterSet.jfields <- function(this) {
    invisible(NULL)
}

CharacterSet.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CharacterSet.jfields(this)
    invisible(this)
}
CharacterSet.jnew_0 <- function() { this <- JR.newObject(CharacterSet.jclass); CharacterSet.jinit_0(this); this }

CharacterSet.jvm_toString_0 <- function(this) {
        return("Default Character Set: Empty Implementation")
}
JR.defineMethod(CharacterSet.jclass, "jm_toString_0", CharacterSet.jvm_toString_0)



