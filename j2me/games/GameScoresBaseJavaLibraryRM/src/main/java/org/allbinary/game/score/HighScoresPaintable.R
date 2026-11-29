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
# package org.allbinary.game.score

HighScoresPaintable.jclass <- JR.newClass("HighScoresPaintable", function() Paintable.jclass, function() list(ColorChangeListener.jclass, UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, myFontProcessor = NULL, basicColor = NULL, highScores = NULL, anchor = 0, charHeight = 0), FALSE)
HighScoresPaintable.jclinitDone <- FALSE
HighScoresPaintable.jclinit <- function() {
    if (!HighScoresPaintable.jclinitDone) {
        HighScoresPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresPaintable.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    this$highScores <- NullHighScoresSingletonFactory.jm_getInstance_0()
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
}

HighScoresPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    HighScoresPaintable.jfields(this)
    invisible(this)
}
HighScoresPaintable.jnew_0 <- function() { this <- JR.newObject(HighScoresPaintable.jclass); HighScoresPaintable.jinit_0(this); this }

HighScoresPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$charHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_updateMeasurement_1", HighScoresPaintable.jvm_updateMeasurement_1)

HighScoresPaintable.jvm_onEvent_1 <- function(this, eventObject) {
        colorChangeEvent <- eventObject
        this$basicColor <- JR.send(colorChangeEvent, "jm_getBasicColorP_0")
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_onEvent_1", HighScoresPaintable.jvm_onEvent_1)

HighScoresPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        width <- JR.send(this$displayInfoSingleton, "jm_getLastWidth_0")
        height <- JR.send(this$displayInfoSingleton, "jm_getLastHeight_0")
        JR.send(graphics, "jm_setColor_1", JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0"))
        heading <- JR.send(this$highScores, "jm_getHeading_0")
        topScoresWidth <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", heading), 1))
        charHeight <- this$charHeight
        JR.send(graphics, "jm_drawString_4", heading, JR.i32((JR.shr(width, 1)) - topScoresWidth), charHeight, this$anchor)
        JR.send(graphics, "jm_drawString_4", JR.send(this$highScores, "jm_getColumnOneHeading_0"), 10, JR.imul(charHeight, 3), this$anchor)
        columnTwoHeading <- JR.send(this$highScores, "jm_getColumnTwoHeading_0")
        columnTwoHeadingWidth <- JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", columnTwoHeading)
        JR.send(graphics, "jm_drawString_4", columnTwoHeading, JR.i32(JR.i32(width - 10) - columnTwoHeadingWidth), JR.imul(charHeight, 3), this$anchor)
        index <- 4
        largestSecondColumnWidth <- columnTwoHeadingWidth
        list <- JR.send(this$highScores, "jm_getList_0")
        size <- JR.send(list, "jm_size_0")
        vectorIndex <- 0
        highScore <- NULL
        while (vectorIndex < size && JR.imul(charHeight, index) < JR.i32(height - (JR.imul(charHeight, 2)))) {
            highScore <- JR.aget(JR.get(list, "objectArray"), vectorIndex)
            nextScoreWidth <- JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", JR.send(highScore, "jm_getScoreString_0"))
            if (nextScoreWidth > largestSecondColumnWidth) {
                largestSecondColumnWidth <- nextScoreWidth
            }
            vectorIndex <- JR.i32(vectorIndex + 1)
        }
        vectorIndex <- 0
        while (vectorIndex < size && JR.imul(charHeight, index) < JR.i32(height - (JR.imul(charHeight, 2)))) {
            highScore <- JR.aget(JR.get(list, "objectArray"), vectorIndex)
            JR.send(graphics, "jm_drawString_4", JR.send(highScore, "jm_getName_0"), 10, JR.imul(charHeight, index), this$anchor)
            JR.send(graphics, "jm_drawString_4", JR.send(highScore, "jm_getScoreString_0"), JR.i32(JR.i32(width - 10) - largestSecondColumnWidth), JR.imul(charHeight, index), this$anchor)
            index <- JR.i32(index + 1)
            vectorIndex <- JR.i32(vectorIndex + 1)
        }
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_paint_1", HighScoresPaintable.jvm_paint_1)

HighScoresPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_setBasicColorP_1", HighScoresPaintable.jvm_setBasicColorP_1)

HighScoresPaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_getBasicColorP_0", HighScoresPaintable.jvm_getBasicColorP_0)

HighScoresPaintable.jvm_setHighScores_1 <- function(this, highScores) {
        this$highScores <- highScores
}
JR.defineMethod(HighScoresPaintable.jclass, "jm_setHighScores_1", HighScoresPaintable.jvm_setHighScores_1)



