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

InputMappingHelpPaintable.jclass <- JR.newClass("InputMappingHelpPaintable", function() HelpPaintable.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, commonSeps = NULL, stringUtil = NULL, basicColorFactory = NULL, NONE = NULL, EMPTY_STRING = NULL, gameInputMappingArray = NULL, keyMappingArray = NULL, actionBasicColor = NULL, inputBasicColorArray = NULL, selectedBasicColor = NULL, updateMyFontProperties = NULL), FALSE)
InputMappingHelpPaintable.jcell_AND <- NULL
InputMappingHelpPaintable.jcell_SEP <- NULL
InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND <- NULL
InputMappingHelpPaintable.jclinitDone <- FALSE
InputMappingHelpPaintable.jclinit <- function() {
    if (!InputMappingHelpPaintable.jclinitDone) {
        InputMappingHelpPaintable.jclinitDone <<- TRUE
        InputMappingHelpPaintable.jcell_AND <<- " and "
        InputMappingHelpPaintable.jcell_SEP <<- ", "
        InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND <<- ", and "
    }
    invisible(NULL)
}
InputMappingHelpPaintable.jstatic_AND <- function() { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_AND }
InputMappingHelpPaintable.jsetstatic_AND <- function(jvalue) { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_AND <<- jvalue; invisible(jvalue) }
InputMappingHelpPaintable.jstatic_SEP <- function() { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_SEP }
InputMappingHelpPaintable.jsetstatic_SEP <- function(jvalue) { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_SEP <<- jvalue; invisible(jvalue) }
InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND <- function() { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND }
InputMappingHelpPaintable.jsetstatic_MORE_THAN_TWO_IN_LIST_AND <- function(jvalue) { InputMappingHelpPaintable.jclinit(); InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND <<- jvalue; invisible(jvalue) }

InputMappingHelpPaintable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
    this$keyMappingArray <- JR.newArray(NULL, 0)
    this$actionBasicColor <- JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY")
    this$inputBasicColorArray <- JR.newArray(NULL, 0, 0)
    invisible(NULL)
    this$updateMyFontProperties <- UpdateMyFontProperties.jnew_0()
    invisible(NULL)
}

InputMappingHelpPaintable.jinit_3 <- function(this, gameInputMappingArray, backgroundBasicColor, basicColor) {
        HelpPaintable.jinit_3(this, "Input Mapping", backgroundBasicColor, basicColor)
        InputMappingHelpPaintable.jfields(this)
        this$gameInputMappingArray <- gameInputMappingArray
        JR.send(this, "jm_update_2", this$NONE, this$NONE)
        if (JR.same(backgroundBasicColor, JR.get(this$basicColorFactory, "WHITE")) || JR.same(basicColor, JR.get(this$basicColorFactory, "WHITE"))) {
            this$selectedBasicColor <- JR.get(this$basicColorFactory, "RED")
        } else {
            this$selectedBasicColor <- JR.get(this$basicColorFactory, "WHITE")
        }
    invisible(this)
}
InputMappingHelpPaintable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(InputMappingHelpPaintable.jclass); InputMappingHelpPaintable.jinit_3(this, jp1, jp2, jp3); this }

InputMappingHelpPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        updateMyFontProperties <- UpdateMyFontProperties.jnew_0()
        JR.set(updateMyFontProperties, "charHeight", JR.send(font, "jm_getHeight_0"))
        stringMaker <- StringMaker.jnew_0()
        inputInfo <- this$inputInfo
        size <- JR.alength(inputInfo)
        JR.set(updateMyFontProperties, "actionStringArray", JR.newArray(NULL, size))
        JR.set(updateMyFontProperties, "keymappingBeginWidthArray", JR.newArray(0, size))
        JR.set(updateMyFontProperties, "actionStringDeltaXArray", JR.newArray(0, size))
        JR.set(updateMyFontProperties, "inputDeltaXArray", JR.newArray(0, size, 0))
        JR.set(updateMyFontProperties, "sepArray", JR.newArray(NULL, size, 0))
        JR.set(updateMyFontProperties, "sepWidthArray", JR.newArray(0, size, 0))
        list <- NULL
        keyMappings <- NULL
        actionString <- NULL
        input <- NULL
        size2 <- 0
        {
            index <- 0
            while (index < size) {
            list <- JR.aget(this$keyMappingArray, index)
            keyMappings <- JR.send(this, "jm_get_1", list)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            actionString <- JR.toString(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.aget(inputInfo, index)), "jm_append_1", JR.get(this$commonSeps, "COLON")), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$commonSeps, "SPACE")))
            JR.aset(JR.get(updateMyFontProperties, "actionStringArray"), index, actionString)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.aset(JR.get(updateMyFontProperties, "keymappingBeginWidthArray"), index, (JR.shr(JR.send(font, "jm_stringWidth_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", JR.aget(JR.get(updateMyFontProperties, "actionStringArray"), index)), "jm_append_1", keyMappings))), 1)))
            JR.aset(JR.get(updateMyFontProperties, "actionStringDeltaXArray"), index, JR.send(font, "jm_stringWidth_1", actionString))
            size2 <- JR.send(list, "jm_size_0")
            JR.aset(JR.get(updateMyFontProperties, "inputDeltaXArray"), index, JR.newArray(0, size2))
            JR.aset(JR.get(updateMyFontProperties, "sepArray"), index, JR.newArray(NULL, size2))
            JR.aset(JR.get(updateMyFontProperties, "sepWidthArray"), index, JR.newArray(0, size2))
            {
                index2 <- 0
                while (index2 < size2) {
                input <- JR.aget(JR.get(list, "objectArray"), index2)
                JR.aset(JR.aget(JR.get(updateMyFontProperties, "inputDeltaXArray"), index), index2, JR.send(font, "jm_stringWidth_1", JR.send(input, "jm_getName_0")))
                JR.aset(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2, this$EMPTY_STRING)
                if (JR.i32(index2 + 1) < JR.send(list, "jm_size_0")) {
                    if (JR.send(list, "jm_size_0") == 2) {
                        JR.aset(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2, InputMappingHelpPaintable.jstatic_AND())
                    } else {
                        if (JR.i32(index2 + 2) == JR.send(list, "jm_size_0")) {
                            JR.aset(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2, InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND())
                        } else {
                            JR.aset(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2, InputMappingHelpPaintable.jstatic_SEP())
                        }
                    }
                }
                if (!JR.same(JR.aget(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2), this$EMPTY_STRING)) {
                    JR.aset(JR.aget(JR.get(updateMyFontProperties, "sepWidthArray"), index), index2, JR.send(font, "jm_stringWidth_1", JR.aget(JR.aget(JR.get(updateMyFontProperties, "sepArray"), index), index2)))
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        this$updateMyFontProperties <- updateMyFontProperties
        JR.sendSuper(InputMappingHelpPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(InputMappingHelpPaintable.jclass, "jm_updateMeasurement_1", InputMappingHelpPaintable.jvm_updateMeasurement_1)

InputMappingHelpPaintable.jvm_update_2 <- function(this, selectedGameKey, selectedInput) {
        stringMaker <- StringMaker.jnew_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", "selected GameKey: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", selectedGameKey)), "jm_append_1", " Input: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", selectedInput))), this, JR.get(this$commonStrings, "UPDATE"))
        gameKeyMapping <- JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0")
        size <- JR.alength(this$gameInputMappingArray)
        keyInfo <- JR.newArray(NULL, size)
        keyMappingArray <- JR.newArray(NULL, size)
        actionBasicColor <- JR.newArray(NULL, size)
        inputBasicColorArray <- JR.newArray(NULL, size)
        gameInputMapping <- NULL
        gameKey <- NULL
        list <- NULL
        {
            index <- 0
            while (index < size) {
            gameInputMapping <- JR.aget(this$gameInputMappingArray, index)
            gameKey <- JR.send(gameInputMapping, "jm_getGameKey_0")
            list <- JR.send(JR.send(gameKeyMapping, "jm_getInputMapping_0"), "jm_getMappedInput_1", gameKey)
            size2 <- JR.send(list, "jm_size_0")
            JR.aset(inputBasicColorArray, index, JR.newArray(NULL, size2))
            {
                index2 <- 0
                while (index2 < size2) {
                JR.aset(JR.aget(inputBasicColorArray, index), index2, this$basicColor)
                    index2 <- JR.i32(index2 + 1)
                }
            }
            if (JR.same(gameKey, selectedGameKey)) {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "Found: selected GameKey: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", selectedGameKey))), this, JR.get(this$commonStrings, "UPDATE"))
                JR.aset(actionBasicColor, index, this$selectedBasicColor)
                indexOfSelectedInput <- JR.send(list, "jm_indexOf_1", selectedInput)
                if (indexOfSelectedInput >= 0) {
                    JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "Found: selected Input: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", selectedInput))), this, JR.get(this$commonStrings, "UPDATE"))
                    JR.aset(JR.aget(inputBasicColorArray, index), indexOfSelectedInput, this$selectedBasicColor)
                }
            } else {
                JR.aset(actionBasicColor, index, this$basicColor)
            }
            JR.aset(keyInfo, index, JR.send(gameInputMapping, "jm_getName_0"))
            JR.aset(keyMappingArray, index, list)
                index <- JR.i32(index + 1)
            }
        }
        this$keyMappingArray <- keyMappingArray
        this$actionBasicColor <- actionBasicColor
        this$inputBasicColorArray <- inputBasicColorArray
        JR.sendSuper(InputMappingHelpPaintable.jclass, this, "jm_setInputInfoP_1", keyInfo)
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(InputMappingHelpPaintable.jclass, "jm_update_2", InputMappingHelpPaintable.jvm_update_2)

InputMappingHelpPaintable.jvm_get_1 <- function(this, keyList) {
        stringBuffer <- StringMaker.jnew_0()
        key <- NULL
        size <- JR.send(keyList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            key <- JR.aget(JR.get(keyList, "objectArray"), index)
            JR.send(stringBuffer, "jm_append_1", JR.send(key, "jm_getName_0"))
            if (JR.i32(index + 1) < JR.send(keyList, "jm_size_0")) {
                if (JR.send(keyList, "jm_size_0") == 2) {
                    JR.send(stringBuffer, "jm_append_1", InputMappingHelpPaintable.jstatic_AND())
                } else {
                    if (JR.i32(index + 2) == JR.send(keyList, "jm_size_0")) {
                        JR.send(stringBuffer, "jm_append_1", InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND())
                    } else {
                        JR.send(stringBuffer, "jm_append_1", InputMappingHelpPaintable.jstatic_SEP())
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(InputMappingHelpPaintable.jclass, "jm_get_1", InputMappingHelpPaintable.jvm_get_1)

InputMappingHelpPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        halfWidth <- JR.send(this$displayInfo, "jm_getLastHalfWidth_0")
        JR.send(graphics, "jm_setColor_1", JR.send(this$basicColor, "jm_intValue_0"))
        JR.send(graphics, "jm_drawString_4", this$title, JR.i32(halfWidth - this$titleBeginWidth), JR.get(this$updateMyFontProperties, "charHeight"), this$anchor)
        inputInfo <- this$inputInfo
        size <- JR.alength(inputInfo)
        y <- 0
        deltaX <- 0
        size2 <- 0
        actionString <- NULL
        input <- NULL
        list <- NULL
        sep <- NULL
        beginWidth <- 0
        {
            index <- 0
            while (index < size) {
            y <- JR.imul((JR.i32(index + 3)), JR.get(this$updateMyFontProperties, "charHeight"))
            deltaX <- 0
            list <- JR.aget(this$keyMappingArray, index)
            size2 <- JR.send(list, "jm_size_0")
            beginWidth <- JR.aget(JR.get(this$updateMyFontProperties, "keymappingBeginWidthArray"), index)
            JR.send(graphics, "jm_setColor_1", JR.send(JR.aget(this$actionBasicColor, index), "jm_intValue_0"))
            actionString <- JR.aget(JR.get(this$updateMyFontProperties, "actionStringArray"), index)
            JR.send(graphics, "jm_drawString_4", actionString, JR.i32(JR.i32(halfWidth - beginWidth) + deltaX), y, this$anchor)
            deltaX <- JR.i32(deltaX + (JR.aget(JR.get(this$updateMyFontProperties, "actionStringDeltaXArray"), index)))
            {
                index2 <- 0
                while (index2 < size2) {
                input <- JR.aget(JR.get(list, "objectArray"), index2)
                JR.send(graphics, "jm_setColor_1", JR.send(JR.aget(JR.aget(this$inputBasicColorArray, index), index2), "jm_intValue_0"))
                JR.send(graphics, "jm_drawString_4", JR.send(input, "jm_getName_0"), JR.i32(JR.i32(halfWidth - beginWidth) + deltaX), y, this$anchor)
                deltaX <- JR.i32(deltaX + (JR.aget(JR.aget(JR.get(this$updateMyFontProperties, "inputDeltaXArray"), index), index2)))
                sep <- JR.aget(JR.aget(JR.get(this$updateMyFontProperties, "sepArray"), index), index2)
                JR.send(graphics, "jm_setColor_1", JR.send(this$basicColor, "jm_intValue_0"))
                JR.send(graphics, "jm_drawString_4", sep, JR.i32(JR.i32(halfWidth - beginWidth) + deltaX), y, this$anchor)
                deltaX <- JR.i32(deltaX + (JR.aget(JR.aget(JR.get(this$updateMyFontProperties, "sepWidthArray"), index), index2)))
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InputMappingHelpPaintable.jclass, "jm_paint_1", InputMappingHelpPaintable.jvm_paint_1)



