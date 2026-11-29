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
# package org.allbinary.graphics.j2me.workarea.canvas

CanvasDom.jclass <- JR.newClass("CanvasDom", function() JObject.jclass, function() list(),
    list(graphicsStrings = NULL, graphicItemHashMap = NULL, angle = 0, dimension = NULL, grid = NULL), FALSE)
CanvasDom.jcell_FRAME <- NULL
CanvasDom.jcell_ROTATE <- NULL
CanvasDom.jcell_SIZE <- NULL
CanvasDom.jcell_X <- NULL
CanvasDom.jcell_Y <- NULL
CanvasDom.jcell_ZOOM <- NULL
CanvasDom.jcell_GRID <- NULL
CanvasDom.jcell_ENABLED <- NULL
CanvasDom.jcell_POSSIBLE <- NULL
CanvasDom.jcell_GRAPHICITEMS <- NULL
CanvasDom.jcell_REAL_SIZE <- NULL
CanvasDom.jclinitDone <- FALSE
CanvasDom.jclinit <- function() {
    if (!CanvasDom.jclinitDone) {
        CanvasDom.jclinitDone <<- TRUE
        CanvasDom.jcell_FRAME <<- "frame"
        CanvasDom.jcell_ROTATE <<- "rotate"
        CanvasDom.jcell_SIZE <<- "size"
        CanvasDom.jcell_X <<- "X"
        CanvasDom.jcell_Y <<- "Y"
        CanvasDom.jcell_ZOOM <<- "zoom"
        CanvasDom.jcell_GRID <<- "grid"
        CanvasDom.jcell_ENABLED <<- "enabled"
        CanvasDom.jcell_POSSIBLE <<- "possible"
        CanvasDom.jcell_GRAPHICITEMS <<- "graphicItems"
        CanvasDom.jcell_REAL_SIZE <<- "realSize"
    }
    invisible(NULL)
}
CanvasDom.jstatic_FRAME <- function() { CanvasDom.jclinit(); CanvasDom.jcell_FRAME }
CanvasDom.jsetstatic_FRAME <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_FRAME <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_ROTATE <- function() { CanvasDom.jclinit(); CanvasDom.jcell_ROTATE }
CanvasDom.jsetstatic_ROTATE <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_ROTATE <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_SIZE <- function() { CanvasDom.jclinit(); CanvasDom.jcell_SIZE }
CanvasDom.jsetstatic_SIZE <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_SIZE <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_X <- function() { CanvasDom.jclinit(); CanvasDom.jcell_X }
CanvasDom.jsetstatic_X <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_X <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_Y <- function() { CanvasDom.jclinit(); CanvasDom.jcell_Y }
CanvasDom.jsetstatic_Y <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_Y <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_ZOOM <- function() { CanvasDom.jclinit(); CanvasDom.jcell_ZOOM }
CanvasDom.jsetstatic_ZOOM <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_ZOOM <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_GRID <- function() { CanvasDom.jclinit(); CanvasDom.jcell_GRID }
CanvasDom.jsetstatic_GRID <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_GRID <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_ENABLED <- function() { CanvasDom.jclinit(); CanvasDom.jcell_ENABLED }
CanvasDom.jsetstatic_ENABLED <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_ENABLED <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_POSSIBLE <- function() { CanvasDom.jclinit(); CanvasDom.jcell_POSSIBLE }
CanvasDom.jsetstatic_POSSIBLE <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_POSSIBLE <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_GRAPHICITEMS <- function() { CanvasDom.jclinit(); CanvasDom.jcell_GRAPHICITEMS }
CanvasDom.jsetstatic_GRAPHICITEMS <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_GRAPHICITEMS <<- jvalue; invisible(jvalue) }
CanvasDom.jstatic_REAL_SIZE <- function() { CanvasDom.jclinit(); CanvasDom.jcell_REAL_SIZE }
CanvasDom.jsetstatic_REAL_SIZE <- function(jvalue) { CanvasDom.jclinit(); CanvasDom.jcell_REAL_SIZE <<- jvalue; invisible(jvalue) }

CanvasDom.jfields <- function(this) {
    this$graphicsStrings <- GraphicsStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CanvasDom.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CanvasDom.jnew_1 <- function(jp1) { this <- JR.newObject(CanvasDom.jclass); CanvasDom.jinit_1(this, jp1); this }

CanvasDom.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(CanvasDom.jclass, "jm_getAngle_0", CanvasDom.jvm_getAngle_0)

CanvasDom.jvm_getGraphicItemHashMap_0 <- function(this) {
        return(this$graphicItemHashMap)
}
JR.defineMethod(CanvasDom.jclass, "jm_getGraphicItemHashMap_0", CanvasDom.jvm_getGraphicItemHashMap_0)

CanvasDom.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(CanvasDom.jclass, "jm_setAngle_1", CanvasDom.jvm_setAngle_1)

CanvasDom.jvm_setWorkArea_2 <- function(this, x, y) {
        JR.send(this, "jm_setDimension_1", IntegerDimension.jnew_2(x, y))
}
JR.defineMethod(CanvasDom.jclass, "jm_setWorkArea_2", CanvasDom.jvm_setWorkArea_2)

CanvasDom.jvm_setGrid_2 <- function(this, gridX, gridY) {
        JR.set(this$grid, "grid", JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", gridX, gridY))
}
JR.defineMethod(CanvasDom.jclass, "jm_setGrid_2", CanvasDom.jvm_setGrid_2)

CanvasDom.jvm_getPointNode_2 <- function(this, point, pointName) {
        document <- WorkAreaJPanel.jm_getDocument_0()
        pointNode <- JR.send(document, "jm_createElement_1", pointName)
        xNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_X())
        xTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(point, "jm_getX_0")))
        JR.send(xNode, "jm_appendChild_1", xTextNode)
        yNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_Y())
        yTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(point, "jm_getY_0")))
        JR.send(yNode, "jm_appendChild_1", yTextNode)
        JR.send(pointNode, "jm_appendChild_1", xNode)
        JR.send(pointNode, "jm_appendChild_1", yNode)
        return(pointNode)
}
JR.defineMethod(CanvasDom.jclass, "jm_getPointNode_2", CanvasDom.jvm_getPointNode_2)

CanvasDom.jvm_toDom_0 <- function(this) {
        document <- WorkAreaJPanel.jm_getDocument_0()
        frameNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_FRAME())
        angleNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_ROTATE())
        angleTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(this, "jm_getAngle_0")))
        JR.send(angleNode, "jm_appendChild_1", angleTextNode)
        sizeNode <- JR.send(this, "jm_getPointNode_2", JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(JR.send(this, "jm_getDimension_0"), "jm_getWidth_0"), JR.send(JR.send(this, "jm_getDimension_0"), "jm_getHeight_0")), CanvasDom.jstatic_SIZE())
        zoomNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_ZOOM())
        zoomTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(JR.send(this, "jm_getGrid_0"), "jm_getZoom_0")))
        JR.send(zoomNode, "jm_appendChild_1", zoomTextNode)
        gridNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_GRID())
        gridSizeNode <- JR.send(this, "jm_getPointNode_2", JR.get(JR.send(this, "jm_getGrid_0"), "grid"), CanvasDom.jstatic_SIZE())
        JR.send(gridNode, "jm_appendChild_1", gridSizeNode)
        enableNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_ENABLED())
        enableTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(JR.send(this, "jm_getGrid_0"), "jm_isGridOn_0")))
        JR.send(enableNode, "jm_appendChild_1", enableTextNode)
        JR.send(gridNode, "jm_appendChild_1", enableNode)
        possibleNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_POSSIBLE())
        possibleTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(JR.send(this, "jm_getGrid_0"), "jm_isGridPossible_0")))
        JR.send(possibleNode, "jm_appendChild_1", possibleTextNode)
        JR.send(gridNode, "jm_appendChild_1", possibleNode)
        realSizeNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_REAL_SIZE())
        vectorCenterGenerator <- VectorCenterGenerator.jnew_0()
        JR.send(vectorCenterGenerator, "jm_calculate_1", JR.send(this, "jm_getGraphicItemHashMap_0"))
        widthNode <- JR.send(document, "jm_createElement_1", JR.get(this$graphicsStrings, "WIDTH"))
        widthTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(vectorCenterGenerator, "jm_getWidth_0")))
        JR.send(widthNode, "jm_appendChild_1", widthTextNode)
        JR.send(realSizeNode, "jm_appendChild_1", widthNode)
        heightNode <- JR.send(document, "jm_createElement_1", JR.get(this$graphicsStrings, "HEIGHT"))
        heightTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(vectorCenterGenerator, "jm_getHeight_0")))
        JR.send(heightNode, "jm_appendChild_1", heightTextNode)
        JR.send(realSizeNode, "jm_appendChild_1", heightNode)
        JR.send(frameNode, "jm_appendChild_1", angleNode)
        JR.send(frameNode, "jm_appendChild_1", sizeNode)
        JR.send(frameNode, "jm_appendChild_1", zoomNode)
        JR.send(frameNode, "jm_appendChild_1", gridNode)
        JR.send(frameNode, "jm_appendChild_1", realSizeNode)
        graphicItemNode <- JR.send(document, "jm_createElement_1", CanvasDom.jstatic_GRAPHICITEMS())
        graphicItemArray <- JR.send(JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(this$graphicItemHashMap, "jm_get_1", JR.aget(graphicItemArray, index))
            if (JR.same(JR.send(item, "jm_getName_0"), LinesGraphicItem.jm_getStaticName_0())) {
                if (JR.send(item, "jm_isValid_0")) {
                    JR.send(graphicItemNode, "jm_appendChild_1", JR.send(item, "jm_toDom_1", this))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(frameNode, "jm_appendChild_1", graphicItemNode)
        return(frameNode)
}
JR.defineMethod(CanvasDom.jclass, "jm_toDom_0", CanvasDom.jvm_toDom_0)

CanvasDom.jvm_getDimension_0 <- function(this) {
        return(this$dimension)
}
JR.defineMethod(CanvasDom.jclass, "jm_getDimension_0", CanvasDom.jvm_getDimension_0)

CanvasDom.jvm_setDimension_1 <- function(this, dimension) {
        this$dimension <- dimension
}
JR.defineMethod(CanvasDom.jclass, "jm_setDimension_1", CanvasDom.jvm_setDimension_1)

CanvasDom.jvm_getGrid_0 <- function(this) {
        return(this$grid)
}
JR.defineMethod(CanvasDom.jclass, "jm_getGrid_0", CanvasDom.jvm_getGrid_0)



