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
# package org.allbinary.graphics.form

CommandCurrentSelectionFormFactory.jclass <- JR.newClass("CommandCurrentSelectionFormFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CommandCurrentSelectionFormFactory.jclinitDone <- FALSE
CommandCurrentSelectionFormFactory.jclinit <- function() {
    if (!CommandCurrentSelectionFormFactory.jclinitDone) {
        CommandCurrentSelectionFormFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandCurrentSelectionFormFactory.jfields <- function(this) {
    invisible(NULL)
}
CommandCurrentSelectionFormFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommandCurrentSelectionFormFactory.jfields(this)
    invisible(this)
}
CommandCurrentSelectionFormFactory.jnew_0 <- function() { this <- JR.newObject(CommandCurrentSelectionFormFactory.jclass); CommandCurrentSelectionFormFactory.jinit_0(this); this }

CommandCurrentSelectionFormFactory.jm_getInstance_8 <- function(title, items, rectangle, formType, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) {
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(TouchFeatureFactory.jm_getInstance_0(), "TOUCH_ENABLED"))) {
            scrollSelectionForm <- CommandCurrentSelectionForm.jnew_6(title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
            JR.send(scrollSelectionForm, "jm_init_2", rectangle, formType)
            return(scrollSelectionForm)
        } else {
            return(ScrollSelectionFormNoneFactory.jm_getInstance_0())
        }
}



