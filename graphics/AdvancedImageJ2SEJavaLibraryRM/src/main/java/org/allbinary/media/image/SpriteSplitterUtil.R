# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

SpriteSplitterUtil.jclass <- JR.newClass("SpriteSplitterUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonSeps = NULL, commonStrings = NULL, ANIMATIONS_LABELS = NULL, DIRECTIONAL_ANIMATIONS = NULL, HORIZONTAL_ANIMATIONS = NULL, HORIZONTAL_SPRITE = NULL, ROW_NAME = NULL, j_ROW = NULL), FALSE)
SpriteSplitterUtil.jcell_instance <- NULL
SpriteSplitterUtil.jclinitDone <- FALSE
SpriteSplitterUtil.jclinit <- function() {
    if (!SpriteSplitterUtil.jclinitDone) {
        SpriteSplitterUtil.jclinitDone <<- TRUE
        SpriteSplitterUtil.jcell_instance <<- SpriteSplitterUtil.jnew_0()
    }
    invisible(NULL)
}
SpriteSplitterUtil.jstatic_instance <- function() { SpriteSplitterUtil.jclinit(); SpriteSplitterUtil.jcell_instance }
SpriteSplitterUtil.jsetstatic_instance <- function(jvalue) { SpriteSplitterUtil.jclinit(); SpriteSplitterUtil.jcell_instance <<- jvalue; invisible(jvalue) }

SpriteSplitterUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$ANIMATIONS_LABELS <- JR.arrayOf(list(), "Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:")
    this$DIRECTIONAL_ANIMATIONS <- "Directional DLRU"
    this$HORIZONTAL_ANIMATIONS <- "Horizontal Animations"
    this$HORIZONTAL_SPRITE <- "Horizontal A=R=Y F=C=X"
    this$ROW_NAME <- JR.arrayOf(list(), "idle", "walk", "attack", "defeat")
    this$j_ROW <- "_row"
    invisible(NULL)
}
SpriteSplitterUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpriteSplitterUtil.jfields(this)
    invisible(this)
}
SpriteSplitterUtil.jnew_0 <- function() { this <- JR.newObject(SpriteSplitterUtil.jclass); SpriteSplitterUtil.jinit_0(this); this }

SpriteSplitterUtil.jm_getInstance_0 <- function() {
        return(SpriteSplitterUtil.jstatic_instance())
}

SpriteSplitterUtil.jvm_process_9 <- function(this, imageProcessorInput, totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, visitor) {
        bufferedImage <- NULL
        generatedBufferedImageArray <- NULL
        bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
        {
            index <- 0
            while (index < JR.alength(bufferedImageArray)) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            JR.send(this$logUtil, "jm_putF_3", spriteType, this, JR.get(this$commonStrings, "RUN"))
            if (JR.same(spriteType, this$HORIZONTAL_SPRITE)) {
                cellHeight <- JR.idiv(JR.send(bufferedImage, "jm_getHeight_0"), totalAnimations)
                cellWidth <- JR.idiv(JR.send(bufferedImage, "jm_getWidth_0"), totalFrames)
                columns <- totalFrames
                rows <- totalAnimations
                generatedBufferedImageArray <- JR.newArray(NULL, rows, columns)
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Processing Individual Cells columns: ", JR.str(columns))), " rows: ")), JR.str(rows)), this, JR.get(this$commonStrings, "RUN"))
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Processing Individual Cells cellHeight: ", JR.str(cellHeight))), " cellWidth: ")), JR.str(cellWidth)), this, JR.get(this$commonStrings, "RUN"))
                imageUtil <- ImageUtil.jm_getInstance_0()
                nameEnding <- NULL
                x <- 0
                y <- 0
                {
                    index2 <- 0
                    while (index2 < rows) {
                    y <- JR.imul(cellHeight, index2)
                    {
                        index3 <- 0
                        while (index3 < columns) {
                        x <- JR.imul(cellWidth, index3)
                        JR.aset(JR.aget(generatedBufferedImageArray, index2), index3, JR.send(bufferedImage, "jm_getSubimage_4", JR.i32(x + widthReduction), JR.i32(y + heightReduction), JR.i32(cellWidth - (JR.imul(widthReduction, 2))), JR.i32(cellHeight - (JR.imul(heightReduction, 2)))))
                        if (increaseWidth != 0 || increaseHeight != 0) {
                            JR.aset(JR.aget(generatedBufferedImageArray, index2), index3, JR.send(imageUtil, "jm_createBufferedImageAllowTranslate_5", JR.aget(JR.aget(generatedBufferedImageArray, index2), index3), JR.i32(cellWidth + increaseWidth), JR.i32(cellHeight + increaseHeight), FALSE, TRUE))
                        }
                        nameEnding <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_appendint_1", index2), "jm_append_1", JR.get(this$commonSeps, "UNDERSCORE")), "jm_appendint_1", index3))
                        JR.send(visitor, "jm_visit_3", JR.aget(JR.aget(generatedBufferedImageArray, index2), index3), nameEnding, index)
                            index3 <- JR.i32(index3 + 1)
                        }
                    }
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                JR.send(this$logUtil, "jm_putF_3", "Processing Rows from Cells", this, JR.get(this$commonStrings, "RUN"))
                imageUnifierProperties <- ImageUnifierProperties.jnew_0()
                JR.send(imageUnifierProperties, "jm_setRows_1", Integer.jm_valueOf_1(1))
                JR.send(imageUnifierProperties, "jm_setColumns_1", Integer.jm_valueOf_1(columns))
                imageUnifierCell <- ImageUnifierCell.jnew_2(Integer.jm_valueOf_1(JR.i32(cellWidth - (JR.imul(2, widthReduction)))), Integer.jm_valueOf_1(JR.i32(cellHeight - (JR.imul(2, heightReduction)))))
                JR.send(imageUnifierProperties, "jm_setImageUnifierCell_1", imageUnifierCell)
                {
                    index2 <- 0
                    while (index2 < rows) {
                    y <- JR.imul(cellHeight, index2)
                    tempBufferedImageArray <- JR.newArray(NULL, columns)
                    {
                        index3 <- 0
                        while (index3 < columns) {
                        JR.aset(tempBufferedImageArray, index3, JR.aget(JR.aget(generatedBufferedImageArray, index2), index3))
                        nameEnding <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_appendint_1", index2), "jm_append_1", JR.get(this$commonSeps, "UNDERSCORE")), "jm_appendint_1", 1), "jm_append_1", this$j_ROW))
                            index3 <- JR.i32(index3 + 1)
                        }
                    }
                    generatedBufferedImage <- JR.send(ImageUnifierUtil.jm_getInstance_0(), "jm_getImage_2", tempBufferedImageArray, imageUnifierProperties)
                    JR.send(visitor, "jm_visit_3", generatedBufferedImage, nameEnding, index)
                        index2 <- JR.i32(index2 + 1)
                    }
                }
            } else if (JR.same(spriteType, this$HORIZONTAL_ANIMATIONS)) {
                invisible(NULL)
            } else if (JR.same(spriteType, this$DIRECTIONAL_ANIMATIONS)) {
                totalFrames2 <- 4
                cellHeight <- JR.idiv(JR.send(bufferedImage, "jm_getHeight_0"), totalFrames2)
                cellWidth <- JR.idiv(JR.send(bufferedImage, "jm_getWidth_0"), totalAnimations)
                columns <- totalAnimations
                rows <- totalFrames2
                generatedBufferedImageArray <- JR.newArray(NULL, rows, columns)
                JR.send(this$logUtil, "jm_putF_3", "Processing Individual Cells for each Direction", this, JR.get(this$commonStrings, "RUN"))
                nameEnding <- NULL
                x <- 0
                y <- 0
                {
                    index2 <- 0
                    while (index2 < rows) {
                    y <- JR.imul(cellHeight, index2)
                    {
                        index3 <- 0
                        while (index3 < columns) {
                        x <- JR.imul(cellWidth, index3)
                        JR.aset(JR.aget(generatedBufferedImageArray, index2), index3, JR.send(bufferedImage, "jm_getSubimage_4", JR.i32(x + widthReduction), JR.i32(y + heightReduction), JR.i32(cellWidth - (JR.imul(widthReduction, 2))), JR.i32(cellHeight - (JR.imul(heightReduction, 2)))))
                        if (increaseWidth != 0 || increaseHeight != 0) {
                            JR.aset(JR.aget(generatedBufferedImageArray, index2), index3, JR.send(ImageUtil.jm_getInstance_0(), "jm_createBufferedImageAllowTranslate_5", JR.aget(JR.aget(generatedBufferedImageArray, index2), index3), JR.i32(cellWidth + increaseWidth), JR.i32(cellHeight + increaseHeight), FALSE, TRUE))
                        }
                        nameEnding <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.aget(JR.get(this$commonStrings, "DIRECTION_NAME"), index2)), "jm_append_1", JR.get(this$commonSeps, "UNDERSCORE")), "jm_appendint_1", index3))
                        JR.send(visitor, "jm_visit_3", JR.aget(JR.aget(generatedBufferedImageArray, index2), index3), nameEnding, index)
                            index3 <- JR.i32(index3 + 1)
                        }
                    }
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                imageUnifierProperties <- ImageUnifierProperties.jnew_0()
                JR.send(imageUnifierProperties, "jm_setRows_1", Integer.jm_valueOf_1(1))
                JR.send(imageUnifierProperties, "jm_setColumns_1", Integer.jm_valueOf_1(columns))
                imageUnifierCell <- ImageUnifierCell.jnew_2(JR.i32(Integer.jm_valueOf_1(JR.i32(cellWidth - (JR.imul(2, widthReduction)))) + increaseWidth), Integer.jm_valueOf_1(JR.i32(JR.i32(cellHeight - (JR.imul(2, heightReduction))) + increaseHeight)))
                JR.send(imageUnifierProperties, "jm_setImageUnifierCell_1", imageUnifierCell)
                JR.send(this$logUtil, "jm_putF_3", "Processing Rows from Cells for each Direction", this, JR.get(this$commonStrings, "RUN"))
                {
                    index2 <- 0
                    while (index2 < rows) {
                    y <- JR.imul(cellHeight, index2)
                    tempBufferedImageArray <- JR.newArray(NULL, columns)
                    {
                        index3 <- 0
                        while (index3 < columns) {
                        JR.aset(tempBufferedImageArray, index3, JR.aget(JR.aget(generatedBufferedImageArray, index2), index3))
                        nameEnding <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.aget(JR.get(this$commonStrings, "DIRECTION_NAME"), index2)), "jm_append_1", JR.get(this$commonSeps, "UNDERSCORE")), "jm_appendint_1", 1), "jm_append_1", this$j_ROW))
                            index3 <- JR.i32(index3 + 1)
                        }
                    }
                    generatedBufferedImage <- JR.send(ImageUnifierUtil.jm_getInstance_0(), "jm_getImage_2", tempBufferedImageArray, imageUnifierProperties)
                    JR.send(visitor, "jm_visit_3", generatedBufferedImage, nameEnding, index)
                        index2 <- JR.i32(index2 + 1)
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(SpriteSplitterUtil.jclass, "jm_process_9", SpriteSplitterUtil.jvm_process_9)



