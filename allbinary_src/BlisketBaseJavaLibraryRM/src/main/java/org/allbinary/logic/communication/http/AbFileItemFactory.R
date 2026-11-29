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
# package org.allbinary.logic.communication.http

AbFileItemFactory.jclass <- JR.newClass("AbFileItemFactory", function() DefaultFileItemFactory.jclass, function() list(),
    list(), FALSE)
AbFileItemFactory.jclinitDone <- FALSE
AbFileItemFactory.jclinit <- function() {
    if (!AbFileItemFactory.jclinitDone) {
        AbFileItemFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileItemFactory.jfields <- function(this) {
    invisible(NULL)
}

AbFileItemFactory.jinit_0 <- function(this) {
        DefaultFileItemFactory.jinit_0(this)
        AbFileItemFactory.jfields(this)
    invisible(this)
}
AbFileItemFactory.jnew_0 <- function() { this <- JR.newObject(AbFileItemFactory.jclass); AbFileItemFactory.jinit_0(this); this }



