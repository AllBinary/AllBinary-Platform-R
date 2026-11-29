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

RaceTrackGameFeature.jclass <- JR.newClass("RaceTrackGameFeature", function() GameFeature.jclass, function() list(),
    list(), FALSE)
RaceTrackGameFeature.jcell_MINI_MAP <- NULL
RaceTrackGameFeature.jcell_AUTO_FINISH_AI <- NULL
RaceTrackGameFeature.jclinitDone <- FALSE
RaceTrackGameFeature.jclinit <- function() {
    if (!RaceTrackGameFeature.jclinitDone) {
        RaceTrackGameFeature.jclinitDone <<- TRUE
        RaceTrackGameFeature.jcell_MINI_MAP <<- RaceTrackGameFeature.jnew_1("Mini Map")
        RaceTrackGameFeature.jcell_AUTO_FINISH_AI <<- RaceTrackGameFeature.jnew_1("Auto Finish AI")
    }
    invisible(NULL)
}
RaceTrackGameFeature.jstatic_MINI_MAP <- function() { RaceTrackGameFeature.jclinit(); RaceTrackGameFeature.jcell_MINI_MAP }
RaceTrackGameFeature.jsetstatic_MINI_MAP <- function(jvalue) { RaceTrackGameFeature.jclinit(); RaceTrackGameFeature.jcell_MINI_MAP <<- jvalue; invisible(jvalue) }
RaceTrackGameFeature.jstatic_AUTO_FINISH_AI <- function() { RaceTrackGameFeature.jclinit(); RaceTrackGameFeature.jcell_AUTO_FINISH_AI }
RaceTrackGameFeature.jsetstatic_AUTO_FINISH_AI <- function(jvalue) { RaceTrackGameFeature.jclinit(); RaceTrackGameFeature.jcell_AUTO_FINISH_AI <<- jvalue; invisible(jvalue) }

RaceTrackGameFeature.jfields <- function(this) {
    invisible(NULL)
}

RaceTrackGameFeature.jinit_1 <- function(this, name) {
        GameFeature.jinit_1(this, name)
        RaceTrackGameFeature.jfields(this)
    invisible(this)
}
RaceTrackGameFeature.jnew_1 <- function(jp1) { this <- JR.newObject(RaceTrackGameFeature.jclass); RaceTrackGameFeature.jinit_1(this, jp1); this }



