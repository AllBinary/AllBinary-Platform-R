# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

ABCharacter.jclass <- JR.newClass("ABCharacter", function() JObject.jclass, function() list(),
    list(), FALSE)
ABCharacter.jclinitDone <- FALSE
ABCharacter.jclinit <- function() {
    if (!ABCharacter.jclinitDone) {
        ABCharacter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABCharacter.jfields <- function(this) {
    invisible(NULL)
}
ABCharacter.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ABCharacter.jfields(this)
    invisible(this)
}
ABCharacter.jnew_0 <- function() { this <- JR.newObject(ABCharacter.jclass); ABCharacter.jinit_0(this); this }

ABCharacter.jm_toString_1 <- function(ch) {
        return(JR.charString(ch))
}



