# Generated Code Do Not Modify
# package org.allbinary.media.image

BufferedImageUtil2.jclass <- JR.newClass("BufferedImageUtil2", function() JObject.jclass, function() list(),
    list(imageUtil = NULL), FALSE)
BufferedImageUtil2.jcell_instance <- NULL
BufferedImageUtil2.jclinitDone <- FALSE
BufferedImageUtil2.jclinit <- function() {
    if (!BufferedImageUtil2.jclinitDone) {
        BufferedImageUtil2.jclinitDone <<- TRUE
        BufferedImageUtil2.jcell_instance <<- BufferedImageUtil2.jnew_0()
    }
    invisible(NULL)
}
BufferedImageUtil2.jstatic_instance <- function() { BufferedImageUtil2.jclinit(); BufferedImageUtil2.jcell_instance }
BufferedImageUtil2.jsetstatic_instance <- function(jvalue) { BufferedImageUtil2.jclinit(); BufferedImageUtil2.jcell_instance <<- jvalue; invisible(jvalue) }

BufferedImageUtil2.jfields <- function(this) {
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    invisible(NULL)
}
BufferedImageUtil2.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedImageUtil2.jfields(this)
    invisible(this)
}
BufferedImageUtil2.jnew_0 <- function() { this <- JR.newObject(BufferedImageUtil2.jclass); BufferedImageUtil2.jinit_0(this); this }

BufferedImageUtil2.jm_getInstance_0 <- function() {
        return(BufferedImageUtil2.jstatic_instance())
}

BufferedImageUtil2.jvm_createSpriteImage_1 <- function(this, bufferedImageArray) {
        columns <- JR.alength(bufferedImageArray)
        max <- columns
        rows <- 0
        if (JR.alength(bufferedImageArray) < columns) {
            columns <- JR.alength(bufferedImageArray)
        }
        rows <- (JR.idiv(JR.alength(bufferedImageArray), columns))
        if (JR.irem(JR.alength(bufferedImageArray), columns) != 0) {
            rows <- JR.i32(rows + 1)
        }
        bufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.imul(JR.send(JR.aget(bufferedImageArray, 0), "jm_getWidth_1", NULL), columns), JR.imul(JR.send(JR.aget(bufferedImageArray, 0), "jm_getHeight_1", NULL), rows))
        g <- JR.send(bufferedImage, "jm_createGraphics_0")
        columnIndex <- 0
        rowIndex <- 0
        {
            index <- 0
            while (index < JR.alength(bufferedImageArray)) {
            if (JR.idiv(index, max) != 0 && JR.irem(index, max) == 0) {
                rowIndex <- JR.i32(rowIndex + 1)
                columnIndex <- 0
            }
            JR.send(g, "jm_drawImage_6", JR.aget(bufferedImageArray, index), JR.imul(JR.send(JR.aget(bufferedImageArray, index), "jm_getWidth_1", NULL), columnIndex), JR.imul(JR.send(JR.aget(bufferedImageArray, index), "jm_getHeight_1", NULL), rowIndex), JR.send(JR.aget(bufferedImageArray, index), "jm_getWidth_1", NULL), JR.send(JR.aget(bufferedImageArray, index), "jm_getHeight_1", NULL), NULL)
            columnIndex <- JR.i32(columnIndex + 1)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(g, "jm_dispose_0")
        return(bufferedImage)
}
JR.defineMethod(BufferedImageUtil2.jclass, "jm_createSpriteImage_1", BufferedImageUtil2.jvm_createSpriteImage_1)



