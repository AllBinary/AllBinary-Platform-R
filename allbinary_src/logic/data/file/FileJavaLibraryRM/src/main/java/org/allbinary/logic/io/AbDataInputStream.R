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
# package org.allbinary.logic.io

AbDataInputStream.jclass <- JR.newClass("AbDataInputStream", function() DataInputStream.jclass, function() list(),
    list(), FALSE)
AbDataInputStream.jclinitDone <- FALSE
AbDataInputStream.jclinit <- function() {
    if (!AbDataInputStream.jclinitDone) {
        AbDataInputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbDataInputStream.jfields <- function(this) {
    invisible(NULL)
}

AbDataInputStream.jinit_1 <- function(this, out) {
        DataInputStream.jinit_1(this, out)
        AbDataInputStream.jfields(this)
    invisible(this)
}
AbDataInputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbDataInputStream.jclass); AbDataInputStream.jinit_1(this, jp1); this }



