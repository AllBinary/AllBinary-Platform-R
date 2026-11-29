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
# package org.allbinary.emulator.device

#TTF
TrueTypeFontUtil.jclass <- JR.newClass("TrueTypeFontUtil", function() TrueTypeFontUtilBase.jclass, function() list(),
    list(preResourceImageUtil = NULL, widthFloatArray = NULL, fontImage = NULL, widthScale = 0), FALSE)
TrueTypeFontUtil.jcell_instance <- NULL
TrueTypeFontUtil.jclinitDone <- FALSE
TrueTypeFontUtil.jclinit <- function() {
    if (!TrueTypeFontUtil.jclinitDone) {
        TrueTypeFontUtil.jclinitDone <<- TRUE
        TrueTypeFontUtil.jcell_instance <<- TrueTypeFontUtil.jnew_0()
    }
    invisible(NULL)
}
TrueTypeFontUtil.jstatic_instance <- function() { TrueTypeFontUtil.jclinit(); TrueTypeFontUtil.jcell_instance }
TrueTypeFontUtil.jsetstatic_instance <- function(jvalue) { TrueTypeFontUtil.jclinit(); TrueTypeFontUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TrueTypeFontUtil.jfields <- function(this) {
    this$preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
    invisible(NULL)
    this$fontImage <- OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()
    invisible(NULL)
    invisible(NULL)
}

TrueTypeFontUtil.jinit_0 <- function(this) {
        TrueTypeFontUtilBase.jinit_1(this, 2)
        TrueTypeFontUtil.jfields(this)
        if (AvianUtil.jm_isAvian_0()) {
            this$widthFloatArray <- JR.arrayOf(numeric(0), 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0)
        } else {
            this$widthFloatArray <- JR.arrayOf(numeric(0), 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0)
        }
        this$widthScale <- (if ((JR.same(this$scale, 2))) 1.2 else 1)
    invisible(this)
}
TrueTypeFontUtil.jnew_0 <- function() { this <- JR.newObject(TrueTypeFontUtil.jclass); TrueTypeFontUtil.jinit_0(this); this }

TrueTypeFontUtil.jm_getInstance_0 <- function() {
        return(TrueTypeFontUtil.jstatic_instance())
}

TrueTypeFontUtil.jvm_getFontBitmapGL_4 <- function(this, gl, filename, cellSize, basicColor) {
        jcaught1 <- tryCatch({
            if (JR.same(this$fontImage, OpenGLESImage.jstatic_NULL_OPENGL_IMAGE())) {
                canvasStrings <- CanvasStrings.jm_getInstance_0()
                openGLCapabilities <- OpenGLCapabilities.jm_getInstance_0()
                if (JR.send(openGLCapabilities, "jm_isTextureSizeValid_1", 1024) && JR.same(this$scale, 2)) {
                    FONT_ATLAS_1024 <- "/font_1024.png"
                    image <- Image.jm_createImageFromInputStream_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceAsStream_1", FONT_ATLAS_1024))
                    JR.send(image, "jm_setName_1", JR.get(canvasStrings, "FONT_ATLAS"))
                    this$fontImage <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image)
                } else if (JR.send(openGLCapabilities, "jm_isTextureSizeValid_1", 512)) {
                    FONT_ATLAS_512 <- "/font_512.png"
                    image <- Image.jm_createImageFromInputStream_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceAsStream_1", FONT_ATLAS_512))
                    JR.send(image, "jm_setName_1", JR.get(canvasStrings, "FONT_ATLAS"))
                    this$fontImage <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image)
                } else {
                    FONT_ATLAS_512 <- "/font_512.png"
                    image <- Image.jm_createImageFromInputStream_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceAsStream_1", FONT_ATLAS_512))
                    JR.send(image, "jm_setName_1", JR.get(canvasStrings, "FONT_ATLAS"))
                    this$fontImage <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image)
                }
                return(this$fontImage)
            } else {
                return(this$fontImage)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "EXCEPTION"), e)
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontBitmapGL_4", TrueTypeFontUtil.jvm_getFontBitmapGL_4)

TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0 <- function(this) {
        image <- JR.send(this, "jm_getFontBitmap_3", NULL, this$cellSize, JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
        imageLoader <- ImageLoader.jnew_0()
        width <- JR.send(image, "jm_getWidth_0")
        height <- JR.send(image, "jm_getHeight_0")
        pixels <- JR.newArray(0, JR.imul(width, height))
        JR.send(image, "jm_getRGB_7", pixels, 0, width, 0, 0, width, height)
        imageData <- ImageData.jnew_4(width, height, 32, PaletteData.jnew_3(0xFF0000, 0xFF00, 0xFF))
        {
            index <- 0
            while (index < JR.alength(pixels)) {
            JR.aset(pixels, index, JR.band(JR.aget(pixels, index), (0xFFFFFF)))
                index <- JR.i32(index + 1)
            }
        }
        {
            row <- 0
            while (row < height) {
            JR.send(imageData, "jm_setPixels_5", 0, row, width, pixels, JR.imul(row, width))
                row <- JR.i32(row + 1)
            }
        }
        JR.set(imageData, "transparentPixel", JR.send(imageData, "jm_getPixel_2", 0, 0))
        JR.set(imageLoader, "data", JR.arrayOf(list(), imageData))
        JR.send(imageLoader, "jm_save_2", JR.concat(JR.str(JR.get(CommonSeps.jm_getInstance_0(), "PERIOD")), JR.str(JR.get(CanvasStrings.jm_getInstance_0(), "FONT_ATLAS"))), SWT.jstatic_IMAGE_PNG())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_saveFontAtlasAsFile_0", TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0)

TrueTypeFontUtil.jvm_getFontBitmap_3 <- function(this, filename, cellSize, basicColor) {
        cellsPerRow2 <- JR.imul(this$CELLS_PER_ROW, 2)
        cellsPerRow3 <- JR.imul(this$CELLS_PER_ROW, 3)
        cellsPerRow4 <- JR.imul(this$CELLS_PER_ROW, 4)
        cellsPerRow5 <- JR.imul(this$CELLS_PER_ROW, 5)
        cellsPerRow6 <- JR.imul(this$CELLS_PER_ROW, 6)
        cellsPerRow7 <- JR.imul(this$CELLS_PER_ROW, 7)
        image <- Image.jm_createImageWH_2(this$textureSize, this$textureSize)
        graphics <- JR.send(image, "jm_getGraphics_0")
        JR.send(graphics, "jm_setColor_1", JR.send(basicColor, "jm_intValue_0"))
        biggestHeight <- 0
        bounds <- Rectangle.jnew_3(JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", 0, 0), cellSize, cellSize)
        x <- 0
        y <- 0
        {
            index <- 0
            while (index < this$size) {
            JR.aset(this$characterArray, 0, JR.send(this$pattern, "jm_charAt_1", index))
            JR.aset(this$j_characterWidth, index, JR.send(bounds, "jm_getMaxX_0"))
            if (JR.i32(JR.send(bounds, "jm_getMaxY_0") - JR.send(JR.send(bounds, "jm_getPoint_0"), "jm_getX_0")) > biggestHeight) {
                biggestHeight <- JR.i32(JR.send(bounds, "jm_getMaxY_0") - JR.send(JR.send(bounds, "jm_getPoint_0"), "jm_getX_0"))
            }
            x <- JR.imul((JR.irem(index, this$CELLS_PER_ROW)), cellSize)
            x <- JR.i32(x + ((JR.shr(cellSize, 1))))
            x <- JR.i32(x - ((JR.shr(JR.aget(this$j_characterWidth, index), 1))))
            y <- JR.i32(-(JR.shr(cellSize, 1)))
            if (index >= this$CELLS_PER_ROW) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow2) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow3) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow4) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow5) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow6) {
                y <- JR.i32(y + (cellSize))
            }
            if (index >= cellsPerRow7) {
                y <- JR.i32(y + (cellSize))
            }
            y <- JR.i32(y + (cellSize))
            y <- JR.i32(y - ((JR.shr(cellSize, 2))))
            JR.send(graphics, "jm_drawChar_4", JR.aget(this$characterArray, 0), x, y, 0)
                index <- JR.i32(index + 1)
            }
        }
        return(image)
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontBitmap_3", TrueTypeFontUtil.jvm_getFontBitmap_3)

TrueTypeFontUtil.jvm_getFontWidths_2 <- function(this, filename, fontSize) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        {
            index <- 0
            while (index < this$size) {
            JR.aset(this$characterArray, 0, JR.send(this$pattern, "jm_charAt_1", index))
            if (JR.same(JR.aget(this$characterArray, 0), 32)) {
                JR.aset(this$j_characterWidth, index, (JR.idiv(fontSize, 4)))
            } else {
                shortPatternIndex <- JR.send(this$shortPattern, "jm_indexOf_1", JR.aget(this$characterArray, 0))
                w <- JR.i32(JR.d2i((JR.aget(this$widthFloatArray, shortPatternIndex) / 75)) + 19)
                JR.aset(this$j_characterWidth, index, w)
                if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt(".")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("1"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) + (4)))
                }
                if (JR.aget(this$characterArray, 0) >= utf8ToInt("a") && JR.aget(this$characterArray, 0) < utf8ToInt("k")) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) - (2)))
                }
                if (JR.aget(this$characterArray, 0) >= utf8ToInt("k") && JR.aget(this$characterArray, 0) < utf8ToInt("v")) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) - (4)))
                }
                if (JR.aget(this$characterArray, 0) >= utf8ToInt("v") && JR.aget(this$characterArray, 0) < utf8ToInt("z")) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) - (8)))
                }
                if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("D"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) - (4)))
                }
                if (JR.aget(this$characterArray, 0) >= utf8ToInt("A") && JR.aget(this$characterArray, 0) <= utf8ToInt("Z")) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.aget(this$j_characterWidth, index) - (2)))
                }
            }
            JR.aset(this$j_characterWidth, index, (JR.aget(this$j_characterWidth, index) * this$widthScale))
                index <- JR.i32(index + 1)
            }
        }
        return(this$j_characterWidth)
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontWidths_2", TrueTypeFontUtil.jvm_getFontWidths_2)



