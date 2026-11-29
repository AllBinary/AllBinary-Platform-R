# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

FlagGameResources.jclass <- JR.newClass("FlagGameResources", function() BasicGameResources.jclass, function() list(),
    list(NAME = NULL, RESOURCE_ICON_ANIMATION = NULL, RESOURCE_ICON_BUILD = NULL, RESOURCE_ICON = NULL, ICON_SIZE = NULL), FALSE)
FlagGameResources.jcell_ICON <- NULL
FlagGameResources.jcell_BUILD <- NULL
FlagGameResources.jcell_DESTROY <- NULL
FlagGameResources.jcell_ICON_BUILD <- NULL
FlagGameResources.jclinitDone <- FALSE
FlagGameResources.jclinit <- function() {
    if (!FlagGameResources.jclinitDone) {
        FlagGameResources.jclinitDone <<- TRUE
        FlagGameResources.jcell_ICON <<- "_icon"
        FlagGameResources.jcell_BUILD <<- "_build"
        FlagGameResources.jcell_DESTROY <<- "_destroy"
        FlagGameResources.jcell_ICON_BUILD <<- JR.concat("_icon", JR.str(FlagGameResources.jstatic_BUILD()))
    }
    invisible(NULL)
}
FlagGameResources.jstatic_ICON <- function() { FlagGameResources.jclinit(); FlagGameResources.jcell_ICON }
FlagGameResources.jsetstatic_ICON <- function(jvalue) { FlagGameResources.jclinit(); FlagGameResources.jcell_ICON <<- jvalue; invisible(jvalue) }
FlagGameResources.jstatic_BUILD <- function() { FlagGameResources.jclinit(); FlagGameResources.jcell_BUILD }
FlagGameResources.jsetstatic_BUILD <- function(jvalue) { FlagGameResources.jclinit(); FlagGameResources.jcell_BUILD <<- jvalue; invisible(jvalue) }
FlagGameResources.jstatic_DESTROY <- function() { FlagGameResources.jclinit(); FlagGameResources.jcell_DESTROY }
FlagGameResources.jsetstatic_DESTROY <- function(jvalue) { FlagGameResources.jclinit(); FlagGameResources.jcell_DESTROY <<- jvalue; invisible(jvalue) }
FlagGameResources.jstatic_ICON_BUILD <- function() { FlagGameResources.jclinit(); FlagGameResources.jcell_ICON_BUILD }
FlagGameResources.jsetstatic_ICON_BUILD <- function(jvalue) { FlagGameResources.jclinit(); FlagGameResources.jcell_ICON_BUILD <<- jvalue; invisible(jvalue) }

FlagGameResources.jfields <- function(this) {
    this$NAME <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON_ANIMATION <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON_BUILD <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$ICON_SIZE <- "_64_by_64.png"
    invisible(NULL)
}

FlagGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    FlagGameResources.jfields(this)
    invisible(this)
}
FlagGameResources.jnew_0 <- function() { this <- JR.newObject(FlagGameResources.jclass); FlagGameResources.jinit_0(this); this }

FlagGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(FlagGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
        string <- JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getName_0")
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", FlagGameResources.jstatic_DESTROY())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", sizeString)
        this$RESOURCE_DESTROY <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", FlagGameResources.jstatic_ICON())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        this$RESOURCE_ICON_ANIMATION <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", FlagGameResources.jstatic_ICON())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", this$ICON_SIZE)
        this$RESOURCE_ICON <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", FlagGameResources.jstatic_ICON_BUILD())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", this$ICON_SIZE)
        this$RESOURCE_ICON_BUILD <- JR.toString(BasicGameResources.jstatic_stringBuffer())
}
JR.defineMethod(FlagGameResources.jclass, "jm_append_2", FlagGameResources.jvm_append_2)



