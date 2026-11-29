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
# package org.allbinary.game.ag.vector

MineVectorData.jclass <- JR.newClass("MineVectorData", function() JObject.jclass, function() list(),
    list(), FALSE)
MineVectorData.jcell_points <- NULL
MineVectorData.jclinitDone <- FALSE
MineVectorData.jclinit <- function() {
    if (!MineVectorData.jclinitDone) {
        MineVectorData.jclinitDone <<- TRUE
        MineVectorData.jcell_points <<- JR.arrayOf(list(), JR.arrayOf(list(), JR.arrayOf(numeric(0), 10, 5), JR.arrayOf(numeric(0), 2, 6), JR.arrayOf(numeric(0), 1000, 1000), JR.arrayOf(numeric(0), 2, 2), JR.arrayOf(numeric(0), 10, 9), JR.arrayOf(numeric(0), 1000, 1000), JR.arrayOf(numeric(0), 10, 2), JR.arrayOf(numeric(0), 2, 9), JR.arrayOf(numeric(0), 1000, 1000), JR.arrayOf(numeric(0), 2, 5), JR.arrayOf(numeric(0), 10, 6), JR.arrayOf(numeric(0), 1000, 1000), JR.arrayOf(numeric(0), 7, 9), JR.arrayOf(numeric(0), 5, 2), JR.arrayOf(numeric(0), 1000, 1000), JR.arrayOf(numeric(0), 7, 2), JR.arrayOf(numeric(0), 5, 9), JR.arrayOf(numeric(0), 1000, 1000)))
    }
    invisible(NULL)
}
MineVectorData.jstatic_points <- function() { MineVectorData.jclinit(); MineVectorData.jcell_points }
MineVectorData.jsetstatic_points <- function(jvalue) { MineVectorData.jclinit(); MineVectorData.jcell_points <<- jvalue; invisible(jvalue) }

MineVectorData.jfields <- function(this) {
    invisible(NULL)
}

MineVectorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MineVectorData.jfields(this)
    invisible(this)
}
MineVectorData.jnew_0 <- function() { this <- JR.newObject(MineVectorData.jclass); MineVectorData.jinit_0(this); this }



