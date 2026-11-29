# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.control.crypt.jcehelper

KeySpecFactory.jclass <- JR.newClass("KeySpecFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
KeySpecFactory.jcell_DES <- NULL
KeySpecFactory.jcell_DESEDE <- NULL
KeySpecFactory.jclinitDone <- FALSE
KeySpecFactory.jclinit <- function() {
    if (!KeySpecFactory.jclinitDone) {
        KeySpecFactory.jclinitDone <<- TRUE
        KeySpecFactory.jcell_DES <<- "DES"
        KeySpecFactory.jcell_DESEDE <<- "DESede"
    }
    invisible(NULL)
}
KeySpecFactory.jstatic_DES <- function() { KeySpecFactory.jclinit(); KeySpecFactory.jcell_DES }
KeySpecFactory.jsetstatic_DES <- function(jvalue) { KeySpecFactory.jclinit(); KeySpecFactory.jcell_DES <<- jvalue; invisible(jvalue) }
KeySpecFactory.jstatic_DESEDE <- function() { KeySpecFactory.jclinit(); KeySpecFactory.jcell_DESEDE }
KeySpecFactory.jsetstatic_DESEDE <- function(jvalue) { KeySpecFactory.jclinit(); KeySpecFactory.jcell_DESEDE <<- jvalue; invisible(jvalue) }

KeySpecFactory.jfields <- function(this) {
    invisible(NULL)
}

KeySpecFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeySpecFactory.jfields(this)
    invisible(this)
}
KeySpecFactory.jnew_0 <- function() { this <- JR.newObject(KeySpecFactory.jclass); KeySpecFactory.jinit_0(this); this }

KeySpecFactory.jm_getInstance_2 <- function(algorithm, keyData) {
        return(NULL)
}



