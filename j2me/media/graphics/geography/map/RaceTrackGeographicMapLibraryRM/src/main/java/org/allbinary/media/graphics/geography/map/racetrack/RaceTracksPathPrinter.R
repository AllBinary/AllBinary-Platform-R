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
# package org.allbinary.media.graphics.geography.map.racetrack

RaceTracksPathPrinter.jclass <- JR.newClass("RaceTracksPathPrinter", function() JObject.jclass, function() list(),
    list(), FALSE)
RaceTracksPathPrinter.jclinitDone <- FALSE
RaceTracksPathPrinter.jclinit <- function() {
    if (!RaceTracksPathPrinter.jclinitDone) {
        RaceTracksPathPrinter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTracksPathPrinter.jfields <- function(this) {
    invisible(NULL)
}
RaceTracksPathPrinter.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTracksPathPrinter.jfields(this)
    invisible(this)
}
RaceTracksPathPrinter.jnew_0 <- function() { this <- JR.newObject(RaceTracksPathPrinter.jclass); RaceTracksPathPrinter.jinit_0(this); this }

RaceTracksPathPrinter.jvm_printPath_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(list, "jm_get_1", index)
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "pathList.add(cellPositionFactory.getInstance"), "jm_append_1", JR.toString(anyType)), "jm_append_1", ");")), this, "printPath")
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(RaceTracksPathPrinter.jclass, "jm_printPath_1", RaceTracksPathPrinter.jvm_printPath_1)

RaceTracksPathPrinter.jvm_printPaths_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.println(JR.str(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", " Path "), "jm_appendint_1", index), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP")))))
            JR.send(this, "jm_printPath_1", JR.send(list, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(RaceTracksPathPrinter.jclass, "jm_printPaths_1", RaceTracksPathPrinter.jvm_printPaths_1)



