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
# package org.allbinary.input.automation.module.generic

GenericConfigData.jclass <- JR.newClass("GenericConfigData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericConfigData.jcell_RELATIVE_PATH <- NULL
GenericConfigData.jcell_CONFIG_PATH <- NULL
GenericConfigData.jcell_MODULE_RELATIVE_PATH <- NULL
GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH <- NULL
GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH <- NULL
GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH <- NULL
GenericConfigData.jclinitDone <- FALSE
GenericConfigData.jclinit <- function() {
    if (!GenericConfigData.jclinitDone) {
        GenericConfigData.jclinitDone <<- TRUE
        GenericConfigData.jcell_RELATIVE_PATH <<- "./"
        GenericConfigData.jcell_CONFIG_PATH <<- "modules/configs/"
        GenericConfigData.jcell_MODULE_RELATIVE_PATH <<- JR.concat(JR.str(JR.concat(JR.str(GenericConfigData.jstatic_RELATIVE_PATH()), JR.str(GenericConfigData.jstatic_CONFIG_PATH()))), "allbinary/input/automation/module/")
        GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH <<- JR.concat(JR.str(GenericConfigData.jstatic_MODULE_RELATIVE_PATH()), "game/")
        GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH <<- JR.concat(JR.str(GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH()), "mmog/")
        GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH <<- "free/"
    }
    invisible(NULL)
}
GenericConfigData.jstatic_RELATIVE_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_RELATIVE_PATH }
GenericConfigData.jsetstatic_RELATIVE_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_RELATIVE_PATH <<- jvalue; invisible(jvalue) }
GenericConfigData.jstatic_CONFIG_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_CONFIG_PATH }
GenericConfigData.jsetstatic_CONFIG_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_CONFIG_PATH <<- jvalue; invisible(jvalue) }
GenericConfigData.jstatic_MODULE_RELATIVE_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_MODULE_RELATIVE_PATH }
GenericConfigData.jsetstatic_MODULE_RELATIVE_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_MODULE_RELATIVE_PATH <<- jvalue; invisible(jvalue) }
GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH }
GenericConfigData.jsetstatic_GAME_MODULE_RELATIVE_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH <<- jvalue; invisible(jvalue) }
GenericConfigData.jstatic_MMO_GAME_MODULE_RELATIVE_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH }
GenericConfigData.jsetstatic_MMO_GAME_MODULE_RELATIVE_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH <<- jvalue; invisible(jvalue) }
GenericConfigData.jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH <- function() { GenericConfigData.jclinit(); GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH }
GenericConfigData.jsetstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH <- function(jvalue) { GenericConfigData.jclinit(); GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH <<- jvalue; invisible(jvalue) }

GenericConfigData.jfields <- function(this) {
    invisible(NULL)
}

GenericConfigData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericConfigData.jfields(this)
    invisible(this)
}
GenericConfigData.jnew_0 <- function() { this <- JR.newObject(GenericConfigData.jclass); GenericConfigData.jinit_0(this); this }



