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
# package org.allbinary.media.graphics.geography.pathfinding

GeographicPathFinderBase.jclass <- JR.newClass("GeographicPathFinderBase", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE <- NULL
GeographicPathFinderBase.jclinitDone <- FALSE
GeographicPathFinderBase.jclinit <- function() {
    if (!GeographicPathFinderBase.jclinitDone) {
        GeographicPathFinderBase.jclinitDone <<- TRUE
        GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE <<- GeographicPathFinderBase.jnew_0()
    }
    invisible(NULL)
}
GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE <- function() { GeographicPathFinderBase.jclinit(); GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE }
GeographicPathFinderBase.jsetstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE <- function(jvalue) { GeographicPathFinderBase.jclinit(); GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE <<- jvalue; invisible(jvalue) }

GeographicPathFinderBase.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
GeographicPathFinderBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicPathFinderBase.jfields(this)
    invisible(this)
}
GeographicPathFinderBase.jnew_0 <- function() { this <- JR.newObject(GeographicPathFinderBase.jclass); GeographicPathFinderBase.jinit_0(this); this }

GeographicPathFinderBase.jvm_searchTotalPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicPathFinderBase.jclass, "jm_searchTotalPath_3", GeographicPathFinderBase.jvm_searchTotalPath_3)

GeographicPathFinderBase.jvm_searchTotalPathN_4 <- function(this, startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicPathFinderBase.jclass, "jm_searchTotalPathN_4", GeographicPathFinderBase.jvm_searchTotalPathN_4)



