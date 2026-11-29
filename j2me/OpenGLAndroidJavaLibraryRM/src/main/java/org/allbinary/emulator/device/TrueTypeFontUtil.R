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
    list(logUtil = NULL, preResourceImageUtil = NULL, realFontSize = 0, fontImage = NULL), FALSE)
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
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
    this$realFontSize <- 18
    this$fontImage <- OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()
    invisible(NULL)
}

TrueTypeFontUtil.jinit_0 <- function(this) {
        TrueTypeFontUtilBase.jinit_1(this, 1)
        TrueTypeFontUtil.jfields(this)
    invisible(this)
}
TrueTypeFontUtil.jnew_0 <- function() { this <- JR.newObject(TrueTypeFontUtil.jclass); TrueTypeFontUtil.jinit_0(this); this }

TrueTypeFontUtil.jm_getInstance_0 <- function() {
        return(TrueTypeFontUtil.jstatic_instance())
}

TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0 <- function(this) {
        jcaught1 <- tryCatch({
            commonStrings <- CommonStrings.jm_getInstance_0()
            file <- JR.send(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"), "jm_getFilesDir_0")
            path <- JR.concat(JR.str(JR.send(file, "jm_getAbsolutePath_0")), JR.str(JR.get(CanvasStrings.jm_getInstance_0(), "FONT_ATLAS")))
            JR.send(this$logUtil, "jm_putF_3", path, this, JR.get(commonStrings, "CONSTRUCTOR"))
            fos <- FileOutputStream.jnew_1(path)
            bitmap <- JR.send((JR.send(JR.get(this$fontImage, "openGLBitmap"), "jm_getImage_0")), "jm_getBitmap_0")
            JR.send(bitmap, "jm_compress_3", JR.get(Bitmap.jstatic_CompressFormat(), "PNG"), 100, fos)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "EXCEPTION"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_saveFontAtlasAsFile_0", TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0)

TrueTypeFontUtil.jvm_getFontBitmapGL_4 <- function(this, gl, filename, cellSize, basicColor) {
        if (JR.same(this$fontImage, OpenGLESImage.jstatic_NULL_OPENGL_IMAGE())) {
            cellsPerRow2 <- JR.imul(this$CELLS_PER_ROW, 2)
            cellsPerRow3 <- JR.imul(this$CELLS_PER_ROW, 3)
            cellsPerRow4 <- JR.imul(this$CELLS_PER_ROW, 4)
            cellsPerRow5 <- JR.imul(this$CELLS_PER_ROW, 5)
            cellsPerRow6 <- JR.imul(this$CELLS_PER_ROW, 6)
            cellsPerRow7 <- JR.imul(this$CELLS_PER_ROW, 7)
            typeface <- Typeface.jstatic_DEFAULT()
            textureSize <- JR.send(this, "jm_getAsTextureSize_1", JR.imul(this$CELLS_PER_ROW, cellSize))
            bitmap <- Bitmap.jm_createBitmap_3(textureSize, textureSize, JR.get(Bitmap.jstatic_Config(), "ARGB_8888"))
            canvas <- Canvas.jnew_1(bitmap)
            paint <- Paint.jnew_0()
            JR.send(paint, "jm_setTypeface_1", typeface)
            JR.send(paint, "jm_setTextSize_1", this$realFontSize)
            JR.send(paint, "jm_setAlpha_1", JR.get(basicColor, "alpha"))
            JR.send(paint, "jm_setColor_1", JR.send(basicColor, "jm_intValue_0"))
            biggestHeight <- 0
            bounds <- Rect.jnew_0()
            x <- 0
            y <- 0
            {
                index <- 0
                while (index < this$size) {
                JR.aset(this$characterArray, 0, JR.send(this$pattern, "jm_charAt_1", index))
                JR.send(paint, "jm_getTextBounds_4", this$characterArray, 0, 1, bounds)
                JR.aset(this$j_characterWidth, index, JR.get(bounds, "right"))
                if (JR.i32(JR.get(bounds, "bottom") - JR.get(bounds, "top")) > biggestHeight) {
                    biggestHeight <- JR.i32(JR.get(bounds, "bottom") - JR.get(bounds, "top"))
                }
                x <- JR.imul((JR.irem(index, this$CELLS_PER_ROW)), cellSize)
                x <- JR.i32(x + ((JR.shr(cellSize, 1))))
                x <- JR.i32(x - ((JR.shr(JR.aget(this$j_characterWidth, index), 1))))
                y <- 0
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
                JR.send(canvas, "jm_drawText_6", this$characterArray, 0, 1, x - 3, y - 6, paint)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(canvas, "jm_save_0")
            image <- AndroidImmutableImage.jm_create_1(bitmap)
            this$fontImage <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image)
            return(this$fontImage)
        } else {
            return(this$fontImage)
        }
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontBitmapGL_4", TrueTypeFontUtil.jvm_getFontBitmapGL_4)

TrueTypeFontUtil.jvm_getFontWidths_2 <- function(this, filename, fontSize) {
        typeface <- Typeface.jstatic_DEFAULT()
        paint <- Paint.jnew_0()
        JR.send(paint, "jm_setTypeface_1", typeface)
        JR.send(paint, "jm_setTextSize_1", fontSize)
        JR.send(paint, "jm_setARGB_4", 255, 255, 255, 255)
        bounds <- Rect.jnew_0()
        {
            index <- 0
            while (index < this$size) {
            JR.aset(this$characterArray, 0, JR.send(this$pattern, "jm_charAt_1", index))
            JR.send(paint, "jm_getTextBounds_4", this$characterArray, 0, 1, bounds)
            if (index < this$lastCapIndex) {
                if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("1"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 3))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("J")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("V")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("2")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("9")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("I")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("N")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("U"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 1))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("4")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("C")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("E")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("O"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 2))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("B")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("D")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("G")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("H")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("T")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("W"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 3))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("A")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("Q")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("R"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 5))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("M"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 6))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("m"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 8))
                } else {
                    JR.aset(this$j_characterWidth, index, JR.get(bounds, "right"))
                }
            } else {
                if (JR.same(JR.aget(this$characterArray, 0), 32)) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 10))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("l")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("i")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("j")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt(".")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("!")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("|"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 6))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("f")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("t")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("u")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("v"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 1))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("r"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") + 2))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("a")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("b")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("g")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("u"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 1))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("o")) || JR.same(JR.aget(this$characterArray, 0), utf8ToInt("e"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 2))
                } else if (JR.same(JR.aget(this$characterArray, 0), utf8ToInt("m"))) {
                    JR.aset(this$j_characterWidth, index, JR.i32(JR.get(bounds, "right") - 7))
                } else {
                    JR.aset(this$j_characterWidth, index, JR.get(bounds, "right"))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.aset(this$j_characterWidth, 0, JR.i32((JR.shr(fontSize, 1)) - 2))
        return(this$j_characterWidth)
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontWidths_2", TrueTypeFontUtil.jvm_getFontWidths_2)



