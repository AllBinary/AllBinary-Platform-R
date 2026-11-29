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
# package org.allbinary.game.displayable.canvas

TitleResource.jclass <- JR.newClass("TitleResource", function() JObject.jclass, function() list(),
    list(), FALSE)
TitleResource.jcell_RESOURCE_TITLE <- NULL
TitleResource.jclinitDone <- FALSE
TitleResource.jclinit <- function() {
    if (!TitleResource.jclinitDone) {
        TitleResource.jclinitDone <<- TRUE
        TitleResource.jcell_RESOURCE_TITLE <<- "/title_sprite_100_by_100.png"
    }
    invisible(NULL)
}
TitleResource.jstatic_RESOURCE_TITLE <- function() { TitleResource.jclinit(); TitleResource.jcell_RESOURCE_TITLE }
TitleResource.jsetstatic_RESOURCE_TITLE <- function(jvalue) { TitleResource.jclinit(); TitleResource.jcell_RESOURCE_TITLE <<- jvalue; invisible(jvalue) }

TitleResource.jfields <- function(this) {
    invisible(NULL)
}
TitleResource.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TitleResource.jfields(this)
    invisible(this)
}
TitleResource.jnew_0 <- function() { this <- JR.newObject(TitleResource.jclass); TitleResource.jinit_0(this); this }



