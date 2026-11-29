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
# package org.allbinary.game.layer.unit

UnitGameResources.jclass <- JR.newClass("UnitGameResources", function() BasicGameResources.jclass, function() list(),
    list(NAME = NULL, RESOURCE_ICON_ANIMATION = NULL, RESOURCE_ICON_BUILD = NULL, RESOURCE_ICON = NULL, ICON_SIZE = NULL), FALSE)
UnitGameResources.jcell_ICON <- NULL
UnitGameResources.jcell_BUILD <- NULL
UnitGameResources.jcell_DESTROY <- NULL
UnitGameResources.jcell_ICON_BUILD <- NULL
UnitGameResources.jclinitDone <- FALSE
UnitGameResources.jclinit <- function() {
    if (!UnitGameResources.jclinitDone) {
        UnitGameResources.jclinitDone <<- TRUE
        UnitGameResources.jcell_ICON <<- "_icon"
        UnitGameResources.jcell_BUILD <<- "_build"
        UnitGameResources.jcell_DESTROY <<- "_destroy"
        UnitGameResources.jcell_ICON_BUILD <<- JR.concat("_icon", JR.str(UnitGameResources.jstatic_BUILD()))
    }
    invisible(NULL)
}
UnitGameResources.jstatic_ICON <- function() { UnitGameResources.jclinit(); UnitGameResources.jcell_ICON }
UnitGameResources.jsetstatic_ICON <- function(jvalue) { UnitGameResources.jclinit(); UnitGameResources.jcell_ICON <<- jvalue; invisible(jvalue) }
UnitGameResources.jstatic_BUILD <- function() { UnitGameResources.jclinit(); UnitGameResources.jcell_BUILD }
UnitGameResources.jsetstatic_BUILD <- function(jvalue) { UnitGameResources.jclinit(); UnitGameResources.jcell_BUILD <<- jvalue; invisible(jvalue) }
UnitGameResources.jstatic_DESTROY <- function() { UnitGameResources.jclinit(); UnitGameResources.jcell_DESTROY }
UnitGameResources.jsetstatic_DESTROY <- function(jvalue) { UnitGameResources.jclinit(); UnitGameResources.jcell_DESTROY <<- jvalue; invisible(jvalue) }
UnitGameResources.jstatic_ICON_BUILD <- function() { UnitGameResources.jclinit(); UnitGameResources.jcell_ICON_BUILD }
UnitGameResources.jsetstatic_ICON_BUILD <- function(jvalue) { UnitGameResources.jclinit(); UnitGameResources.jcell_ICON_BUILD <<- jvalue; invisible(jvalue) }

UnitGameResources.jfields <- function(this) {
    this$NAME <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON_ANIMATION <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON_BUILD <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_ICON <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$ICON_SIZE <- "_64_by_64.png"
    invisible(NULL)
}

UnitGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    UnitGameResources.jfields(this)
    invisible(this)
}
UnitGameResources.jnew_0 <- function() { this <- JR.newObject(UnitGameResources.jclass); UnitGameResources.jinit_0(this); this }

UnitGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(UnitGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
        string <- JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getName_0")
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", UnitGameResources.jstatic_DESTROY())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", sizeString)
        this$RESOURCE_DESTROY <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", UnitGameResources.jstatic_ICON())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        this$RESOURCE_ICON_ANIMATION <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", UnitGameResources.jstatic_ICON())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", this$ICON_SIZE)
        this$RESOURCE_ICON <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", UnitGameResources.jstatic_ICON_BUILD())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", this$ICON_SIZE)
        this$RESOURCE_ICON_BUILD <- JR.toString(BasicGameResources.jstatic_stringBuffer())
}
JR.defineMethod(UnitGameResources.jclass, "jm_append_2", UnitGameResources.jvm_append_2)

UnitGameResources.jvm_getString_0 <- function(this) {
        if (AndroidUtil.jm_isAndroid_0()) {
            return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getStringForFeature_1", JR.get(GraphicsFeatureFactory.jm_getInstance_0(), "SPRITE_QUARTER_ROTATION_GRAPHICS")))
        } else {
            return(JR.sendSuper(UnitGameResources.jclass, this, "jm_getString_0"))
        }
}
JR.defineMethod(UnitGameResources.jclass, "jm_getString_0", UnitGameResources.jvm_getString_0)



