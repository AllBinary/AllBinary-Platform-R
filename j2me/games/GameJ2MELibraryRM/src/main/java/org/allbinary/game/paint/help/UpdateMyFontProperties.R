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
# package org.allbinary.game.paint.help

UpdateMyFontProperties.jclass <- JR.newClass("UpdateMyFontProperties", function() JObject.jclass, function() list(),
    list(actionStringArray = NULL, keymappingBeginWidthArray = NULL, actionStringDeltaXArray = NULL, inputDeltaXArray = NULL, sepArray = NULL, sepWidthArray = NULL, charHeight = 0), FALSE)
UpdateMyFontProperties.jclinitDone <- FALSE
UpdateMyFontProperties.jclinit <- function() {
    if (!UpdateMyFontProperties.jclinitDone) {
        UpdateMyFontProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateMyFontProperties.jfields <- function(this) {
    this$actionStringArray <- JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0")
    this$keymappingBeginWidthArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    this$actionStringDeltaXArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    this$inputDeltaXArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY")
    this$sepArray <- JR.get(StringUtil.jm_getInstance_0(), "ONE_EMPTY_STRING_ARRAY_OF_ARRAYS")
    this$sepWidthArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY")
    invisible(NULL)
    invisible(NULL)
}
UpdateMyFontProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UpdateMyFontProperties.jfields(this)
    invisible(this)
}
UpdateMyFontProperties.jnew_0 <- function() { this <- JR.newObject(UpdateMyFontProperties.jclass); UpdateMyFontProperties.jinit_0(this); this }



