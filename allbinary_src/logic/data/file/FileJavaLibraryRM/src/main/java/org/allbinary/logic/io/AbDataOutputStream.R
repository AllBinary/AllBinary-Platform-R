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

AbDataOutputStream.jclass <- JR.newClass("AbDataOutputStream", function() DataOutputStream.jclass, function() list(),
    list(), FALSE)
AbDataOutputStream.jclinitDone <- FALSE
AbDataOutputStream.jclinit <- function() {
    if (!AbDataOutputStream.jclinitDone) {
        AbDataOutputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbDataOutputStream.jfields <- function(this) {
    invisible(NULL)
}

AbDataOutputStream.jinit_1 <- function(this, out) {
        DataOutputStream.jinit_1(this, out)
        AbDataOutputStream.jfields(this)
    invisible(this)
}
AbDataOutputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbDataOutputStream.jclass); AbDataOutputStream.jinit_1(this, jp1); this }



