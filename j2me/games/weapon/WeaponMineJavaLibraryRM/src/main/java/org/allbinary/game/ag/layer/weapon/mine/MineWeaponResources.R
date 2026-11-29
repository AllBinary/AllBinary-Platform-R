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
# package org.allbinary.game.ag.layer.weapon.mine

MineWeaponResources.jclass <- JR.newClass("MineWeaponResources", function() BasicGameResources.jclass, function() list(),
    list(DROP_TEXT_RESOURCE = NULL, DROP_RESOURCE = NULL, DROP_ICON_RESOURCE = NULL), FALSE)
MineWeaponResources.jcell_instance <- NULL
MineWeaponResources.jclinitDone <- FALSE
MineWeaponResources.jclinit <- function() {
    if (!MineWeaponResources.jclinitDone) {
        MineWeaponResources.jclinitDone <<- TRUE
        MineWeaponResources.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
MineWeaponResources.jstatic_instance <- function() { MineWeaponResources.jclinit(); MineWeaponResources.jcell_instance }
MineWeaponResources.jsetstatic_instance <- function(jvalue) { MineWeaponResources.jclinit(); MineWeaponResources.jcell_instance <<- jvalue; invisible(jvalue) }

MineWeaponResources.jfields <- function(this) {
    this$DROP_TEXT_RESOURCE <- "/mine_drop_text_20_by_20.png"
    this$DROP_RESOURCE <- "/mine_drop_20_by_20.png"
    this$DROP_ICON_RESOURCE <- "/mine_drop_icon_20_by_20.png"
    invisible(NULL)
}

MineWeaponResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    MineWeaponResources.jfields(this)
        ROOT <- "/mine"
        SMALL <- "_20_by_20.png"
        MEDIUM <- SMALL
        SIZE_FOUR <- SMALL
        SIZE_FIVE <- SMALL
        SIZE_SIX <- SMALL
        SIZE <- JR.arrayOf(list(), SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        JR.sendSuper(MineWeaponResources.jclass, this, "jm_init_2", ROOT, SIZE)
    invisible(this)
}
MineWeaponResources.jnew_0 <- function() { this <- JR.newObject(MineWeaponResources.jclass); MineWeaponResources.jinit_0(this); this }

MineWeaponResources.jm_getInstance_0 <- function() {
        if (JR.same(MineWeaponResources.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            MineWeaponResources.jsetstatic_instance(MineWeaponResources.jnew_0())
        }
        return(MineWeaponResources.jstatic_instance())
}



