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
# package org.allbinary.logic.java.characters

CharacterSetData.jclass <- JR.newClass("CharacterSetData", function() JObject.jclass, function() list(),
    list(US_ASCII = NULL, ISO_8859_1 = NULL, UTF_8 = NULL, UTF_16 = NULL, UTF_16BE = NULL, UTF_16LE = NULL), FALSE)
CharacterSetData.jcell_instance <- NULL
CharacterSetData.jclinitDone <- FALSE
CharacterSetData.jclinit <- function() {
    if (!CharacterSetData.jclinitDone) {
        CharacterSetData.jclinitDone <<- TRUE
        CharacterSetData.jcell_instance <<- CharacterSetData.jnew_0()
    }
    invisible(NULL)
}
CharacterSetData.jstatic_instance <- function() { CharacterSetData.jclinit(); CharacterSetData.jcell_instance }
CharacterSetData.jsetstatic_instance <- function(jvalue) { CharacterSetData.jclinit(); CharacterSetData.jcell_instance <<- jvalue; invisible(jvalue) }

CharacterSetData.jfields <- function(this) {
    this$US_ASCII <- "US-ASCII"
    this$ISO_8859_1 <- "ISO-8859-1"
    this$UTF_8 <- "UTF-8"
    this$UTF_16 <- "UTF-16"
    this$UTF_16BE <- "UTF-16BE"
    this$UTF_16LE <- "UTF-16LE"
    invisible(NULL)
}

CharacterSetData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CharacterSetData.jfields(this)
    invisible(this)
}
CharacterSetData.jnew_0 <- function() { this <- JR.newObject(CharacterSetData.jclass); CharacterSetData.jinit_0(this); this }

CharacterSetData.jm_getInstance_0 <- function() {
        return(CharacterSetData.jstatic_instance())
}



