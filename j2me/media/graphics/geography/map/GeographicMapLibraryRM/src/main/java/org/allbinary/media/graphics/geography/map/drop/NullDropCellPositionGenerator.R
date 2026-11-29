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
# package org.allbinary.media.graphics.geography.map.drop

NullDropCellPositionGenerator.jclass <- JR.newClass("NullDropCellPositionGenerator", function() BaseDropCellPositionGenerator.jclass, function() list(),
    list(), FALSE)
NullDropCellPositionGenerator.jcell_instance <- NULL
NullDropCellPositionGenerator.jclinitDone <- FALSE
NullDropCellPositionGenerator.jclinit <- function() {
    if (!NullDropCellPositionGenerator.jclinitDone) {
        NullDropCellPositionGenerator.jclinitDone <<- TRUE
        NullDropCellPositionGenerator.jcell_instance <<- NullDropCellPositionGenerator.jnew_0()
    }
    invisible(NULL)
}
NullDropCellPositionGenerator.jstatic_instance <- function() { NullDropCellPositionGenerator.jclinit(); NullDropCellPositionGenerator.jcell_instance }
NullDropCellPositionGenerator.jsetstatic_instance <- function(jvalue) { NullDropCellPositionGenerator.jclinit(); NullDropCellPositionGenerator.jcell_instance <<- jvalue; invisible(jvalue) }

NullDropCellPositionGenerator.jfields <- function(this) {
    invisible(NULL)
}
NullDropCellPositionGenerator.jinit_0 <- function(this) {
    BaseDropCellPositionGenerator.jinit_0(this)
    NullDropCellPositionGenerator.jfields(this)
    invisible(this)
}
NullDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(NullDropCellPositionGenerator.jclass); NullDropCellPositionGenerator.jinit_0(this); this }

NullDropCellPositionGenerator.jm_getInstance_0 <- function() {
        return(NullDropCellPositionGenerator.jstatic_instance())
}



