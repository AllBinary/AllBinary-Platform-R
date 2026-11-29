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
# package org.allbinary.ag.game.vector

HealthVectorData.jclass <- JR.newClass("HealthVectorData", function() JObject.jclass, function() list(),
    list(), FALSE)
HealthVectorData.jcell_points <- NULL
HealthVectorData.jclinitDone <- FALSE
HealthVectorData.jclinit <- function() {
    if (!HealthVectorData.jclinitDone) {
        HealthVectorData.jclinitDone <<- TRUE
        HealthVectorData.jcell_points <<- JR.arrayOf(list(), JR.arrayOf(list(), JR.arrayOf(numeric(0), 2, 1), JR.arrayOf(numeric(0), 3, 2), JR.arrayOf(numeric(0), 3, 2), JR.arrayOf(numeric(0), 4, 1), JR.arrayOf(numeric(0), 4, 1), JR.arrayOf(numeric(0), 5, 1), JR.arrayOf(numeric(0), 5, 1), JR.arrayOf(numeric(0), 6, 2), JR.arrayOf(numeric(0), 6, 2), JR.arrayOf(numeric(0), 6, 3), JR.arrayOf(numeric(0), 6, 3), JR.arrayOf(numeric(0), 3, 6), JR.arrayOf(numeric(0), 3, 6), JR.arrayOf(numeric(0), 0, 3), JR.arrayOf(numeric(0), 0, 3), JR.arrayOf(numeric(0), 0, 2), JR.arrayOf(numeric(0), 0, 2), JR.arrayOf(numeric(0), 1, 1), JR.arrayOf(numeric(0), 1, 1), JR.arrayOf(numeric(0), 2, 1), JR.arrayOf(numeric(0), 1000, 1000)))
    }
    invisible(NULL)
}
HealthVectorData.jstatic_points <- function() { HealthVectorData.jclinit(); HealthVectorData.jcell_points }
HealthVectorData.jsetstatic_points <- function(jvalue) { HealthVectorData.jclinit(); HealthVectorData.jcell_points <<- jvalue; invisible(jvalue) }

HealthVectorData.jfields <- function(this) {
    invisible(NULL)
}
HealthVectorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HealthVectorData.jfields(this)
    invisible(this)
}
HealthVectorData.jnew_0 <- function() { this <- JR.newObject(HealthVectorData.jclass); HealthVectorData.jinit_0(this); this }



