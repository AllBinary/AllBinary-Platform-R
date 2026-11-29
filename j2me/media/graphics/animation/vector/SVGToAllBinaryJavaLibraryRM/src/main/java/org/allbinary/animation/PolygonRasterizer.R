# Generated Code Do Not Modify
# package org.allbinary.animation

PolygonRasterizer.jclass <- JR.newClass("PolygonRasterizer", function() JObject.jclass, function() list(),
    list(), FALSE)
PolygonRasterizer.jcell_instance <- NULL
PolygonRasterizer.jclinitDone <- FALSE
PolygonRasterizer.jclinit <- function() {
    if (!PolygonRasterizer.jclinitDone) {
        PolygonRasterizer.jclinitDone <<- TRUE
        PolygonRasterizer.jcell_instance <<- PolygonRasterizer.jnew_0()
    }
    invisible(NULL)
}
PolygonRasterizer.jstatic_instance <- function() { PolygonRasterizer.jclinit(); PolygonRasterizer.jcell_instance }
PolygonRasterizer.jsetstatic_instance <- function(jvalue) { PolygonRasterizer.jclinit(); PolygonRasterizer.jcell_instance <<- jvalue; invisible(jvalue) }

PolygonRasterizer.jfields <- function(this) {
    invisible(NULL)
}
PolygonRasterizer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PolygonRasterizer.jfields(this)
    invisible(this)
}
PolygonRasterizer.jnew_0 <- function() { this <- JR.newObject(PolygonRasterizer.jclass); PolygonRasterizer.jinit_0(this); this }

PolygonRasterizer.jm_getInstance_0 <- function() {
        return(PolygonRasterizer.jstatic_instance())
}

PolygonRasterizer.jvm_getPixelBuffer_6 <- function(this, svgPath, pathX, pathY, pixelBuffer, width, height) {
        pointCount <- PathParser.jm_parsePath_4(svgPath, pathX, pathY, JR.alength(pathX))
        {
            i <- 0
            while (i < JR.alength(pixelBuffer)) {
            JR.aset(pixelBuffer, i, JR.i32(0xFFFFFFFF))
                i <- JR.i32(i + 1)
            }
        }
        JR.send(PolygonRasterizer.jm_getInstance_0(), "jm_fillPolygon_7", pathX, pathY, pointCount, pixelBuffer, width, height, JR.i32(0xFFFF00FF))
        return(pixelBuffer)
}
JR.defineMethod(PolygonRasterizer.jclass, "jm_getPixelBuffer_6", PolygonRasterizer.jvm_getPixelBuffer_6)

PolygonRasterizer.jvm_fillPolygon_7 <- function(this, polyX, polyY, numPoints, buffer, width, height, colorRGB) {
        if (numPoints < 3) {
            return(invisible(NULL))
        }
        fixedPoint <- FixedPoint.jm_getInstance_0()
        x <- JR.newArray(0, numPoints)
        y <- JR.newArray(0, numPoints)
        minY <- height
        maxY <- 0
        {
            i <- 0
            while (i < numPoints) {
            JR.aset(x, i, JR.send(fixedPoint, "jm_toInt_1", JR.aget(polyX, i)))
            JR.aset(y, i, JR.send(fixedPoint, "jm_toInt_1", JR.aget(polyY, i)))
            if (JR.aget(y, i) < minY) {
                minY <- JR.aget(y, i)
            }
            if (JR.aget(y, i) > maxY) {
                maxY <- JR.aget(y, i)
            }
                i <- JR.i32(i + 1)
            }
        }
        if (minY < 0) {
            minY <- 0
        }
        if (maxY >= height) {
            maxY <- JR.i32(height - 1)
        }
        scanlineX <- JR.newArray(0, numPoints)
        {
            scanY <- minY
            while (scanY <= maxY) {
            intersectCount <- 0
            {
                i <- 0
                while (i < numPoints) {
                next_ <- JR.irem((JR.i32(i + 1)), numPoints)
                x1 <- JR.aget(x, i)
                y1 <- JR.aget(y, i)
                x2 <- JR.aget(x, next_)
                y2 <- JR.aget(y, next_)
                if ((y1 < scanY && y2 >= scanY) || (y2 < scanY && y1 >= scanY)) {
                    if (y2 != y1) {
                        interX <- JR.i32(x1 + JR.idiv(JR.imul((JR.i32(scanY - y1)), (JR.i32(x2 - x1))), (JR.i32(y2 - y1))))
                        JR.aset(scanlineX, { jvalue <- intersectCount; intersectCount <- JR.i32(jvalue + 1); jvalue }, interX)
                    }
                }
                    i <- JR.i32(i + 1)
                }
            }
            {
                i <- 0
                while (i < JR.i32(intersectCount - 1)) {
                {
                    j <- JR.i32(i + 1)
                    while (j < intersectCount) {
                    if (JR.aget(scanlineX, i) > JR.aget(scanlineX, j)) {
                        temp <- JR.aget(scanlineX, i)
                        JR.aset(scanlineX, i, JR.aget(scanlineX, j))
                        JR.aset(scanlineX, j, temp)
                    }
                        j <- JR.i32(j + 1)
                    }
                }
                    i <- JR.i32(i + 1)
                }
            }
            {
                i <- 0
                while (i < intersectCount) {
                if (JR.i32(i + 1) >= intersectCount) {
                    break
                }
                startX <- JR.aget(scanlineX, i)
                endX <- JR.aget(scanlineX, JR.i32(i + 1))
                if (startX < 0) {
                    startX <- 0
                }
                if (endX >= width) {
                    endX <- JR.i32(width - 1)
                }
                rowOffset <- JR.imul(scanY, width)
                {
                    pixelX <- startX
                    while (pixelX <= endX) {
                    JR.aset(buffer, JR.i32(rowOffset + pixelX), colorRGB)
                        pixelX <- JR.i32(pixelX + 1)
                    }
                }
                    i <- JR.i32(i + (2))
                }
            }
                scanY <- JR.i32(scanY + 1)
            }
        }
}
JR.defineMethod(PolygonRasterizer.jclass, "jm_fillPolygon_7", PolygonRasterizer.jvm_fillPolygon_7)

PolygonRasterizer.jvm_main_1 <- function(this, args) {
        width <- 100
        height <- 100
        pathX <- JR.newArray(0, 200)
        pathY <- JR.newArray(0, 200)
        pixelBuffer <- JR.newArray(0, JR.imul(width, height))
        svgPath <- "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        JR.send(PolygonRasterizer.jm_getInstance_0(), "jm_getPixelBuffer_6", svgPath, pathX, pathY, pixelBuffer, width, height)
}
JR.defineMethod(PolygonRasterizer.jclass, "jm_main_1", PolygonRasterizer.jvm_main_1)



