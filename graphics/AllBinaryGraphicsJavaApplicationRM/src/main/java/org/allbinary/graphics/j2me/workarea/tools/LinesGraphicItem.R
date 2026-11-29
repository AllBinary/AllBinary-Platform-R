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
# package org.allbinary.graphics.j2me.workarea.tools

LinesGraphicItem.jclass <- JR.newClass("LinesGraphicItem", function() JObject.jclass, function() list(GraphicItemInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, gameInputStrings = NULL, treeNode = NULL, pointTreeNodeVector = NULL, currentMousePoint = NULL, fulcrumPoint = NULL, active = FALSE, theta = 0, color = NULL, points = NULL), FALSE)
LinesGraphicItem.jcell_RECT <- NULL
LinesGraphicItem.jcell_ARC <- NULL
LinesGraphicItem.jcell_STRING <- NULL
LinesGraphicItem.jcell_CHAR <- NULL
LinesGraphicItem.jcell_IMAGE <- NULL
LinesGraphicItem.jcell_item <- 0
LinesGraphicItem.jcell_NAME <- NULL
LinesGraphicItem.jclinitDone <- FALSE
LinesGraphicItem.jclinit <- function() {
    if (!LinesGraphicItem.jclinitDone) {
        LinesGraphicItem.jclinitDone <<- TRUE
        LinesGraphicItem.jcell_RECT <<- "rect"
        LinesGraphicItem.jcell_ARC <<- "arc"
        LinesGraphicItem.jcell_STRING <<- "string"
        LinesGraphicItem.jcell_CHAR <<- "char"
        LinesGraphicItem.jcell_IMAGE <<- "image"
        LinesGraphicItem.jcell_item <<- 0
        LinesGraphicItem.jcell_NAME <<- "Line Tool"
    }
    invisible(NULL)
}
LinesGraphicItem.jstatic_RECT <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_RECT }
LinesGraphicItem.jsetstatic_RECT <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_RECT <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_ARC <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_ARC }
LinesGraphicItem.jsetstatic_ARC <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_ARC <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_STRING <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_STRING }
LinesGraphicItem.jsetstatic_STRING <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_STRING <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_CHAR <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_CHAR }
LinesGraphicItem.jsetstatic_CHAR <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_CHAR <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_IMAGE <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_IMAGE }
LinesGraphicItem.jsetstatic_IMAGE <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_IMAGE <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_item <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_item }
LinesGraphicItem.jsetstatic_item <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_item <<- jvalue; invisible(jvalue) }
LinesGraphicItem.jstatic_NAME <- function() { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_NAME }
LinesGraphicItem.jsetstatic_NAME <- function(jvalue) { LinesGraphicItem.jclinit(); LinesGraphicItem.jcell_NAME <<- jvalue; invisible(jvalue) }

LinesGraphicItem.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$active <- FALSE
    this$theta <- 0
    this$color <- Color.jnew_1(JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), "jm_intValue_0"))
    invisible(NULL)
    invisible(NULL)
}

LinesGraphicItem.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LinesGraphicItem.jfields(this)
        this$points <- Points.jnew_0()
        jcaught1 <- tryCatch({
            JR.send(this, "jm_init_0")
            this$active <- TRUE
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
LinesGraphicItem.jnew_0 <- function() { this <- JR.newObject(LinesGraphicItem.jclass); LinesGraphicItem.jinit_0(this); this }

LinesGraphicItem.jinit_1 <- function(this, linesNode) {
    JObject.jinit_0(this)
    LinesGraphicItem.jfields(this)
        this$points <- Points.jnew_0()
        JR.send(this, "jm_init_0")
        this$active <- FALSE
        lineNodes <- JR.send(DomHelper.jm_getInstance_0(), "jm_getWithoutTextNodes_1", JR.send(linesNode, "jm_getChildNodes_0"))
        numberOfLines <- JR.send(lineNodes, "jm_size_0")
        {
            index <- 0
            while (index < numberOfLines) {
            lineNode <- JR.send(lineNodes, "jm_get_1", index)
            pointNodes <- JR.send(DomHelper.jm_getInstance_0(), "jm_getWithoutTextNodes_1", JR.send(lineNode, "jm_getChildNodes_0"))
            pointOneNode <- JR.send(DomHelper.jm_getInstance_0(), "jm_searchNodeList_2", JR.get(PointsDomUtil.jm_getInstance_0(), "POINTONE"), pointNodes)
            JR.send(this, "jm_addPoint_1", JR.send(pointOneNode, "jm_getChildNodes_0"))
            if (index == JR.i32(numberOfLines - 1)) {
                pointTwoNode <- JR.send(DomHelper.jm_getInstance_0(), "jm_searchNodeList_2", JR.get(PointsDomUtil.jm_getInstance_0(), "POINTTWO"), pointNodes)
                JR.send(this, "jm_addPoint_1", JR.send(pointTwoNode, "jm_getChildNodes_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
        if (numberOfLines == 0) {
            JR.throw(Exception.jnew_1("Lines node does not contain a line"))
        }
    invisible(this)
}
LinesGraphicItem.jnew_1 <- function(jp1) { this <- JR.newObject(LinesGraphicItem.jclass); LinesGraphicItem.jinit_1(this, jp1); this }

LinesGraphicItem.jvm_init_0 <- function(this) {
        this$treeNode <- DefaultMutableTreeNode.jnew_1(JR.concat(JR.str(JR.get(PointsDomUtil.jm_getInstance_0(), "LINES")), JR.str(LinesGraphicItem.jstatic_item())))
        LinesGraphicItem.jsetstatic_item(JR.i32(LinesGraphicItem.jstatic_item() + 1))
        JR.send(this$points, "jm_init_0")
        this$pointTreeNodeVector <- BasicArrayListD.jnew_0()
        this$fulcrumPoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", 0, 0)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_init_0", LinesGraphicItem.jvm_init_0)

LinesGraphicItem.jvm_translate_2 <- function(this, x, y) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", JR.concat("Translating: ", JR.str(JR.send(this$points, "jm_getPoints_0"))))
        basicGraphicsPipeline <- BasicGraphicsPipeline.jnew_1(JR.send(this$points, "jm_getPoints_0"))
        JR.send(basicGraphicsPipeline, "jm_translate_2", x, y)
        this$points <- Points.jnew_0()
        JR.send(this$points, "jm_addPoints_1", JR.send(basicGraphicsPipeline, "jm_getMatrix_0"))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_translate_2", LinesGraphicItem.jvm_translate_2)

LinesGraphicItem.jvm_setRotate_1 <- function(this, theta) {
        while (theta > 2 * Math.jstatic_PI()) {
            theta <- theta - (2 * Math.jstatic_PI())
        }
        while (theta < 0) {
            theta <- theta + (2 * Math.jstatic_PI())
        }
        this$theta <- theta
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_setRotate_1", LinesGraphicItem.jvm_setRotate_1)

LinesGraphicItem.jvm_addRotate_1 <- function(this, theta) {
        JR.send(this, "jm_setRotate_1", this$theta + theta)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_addRotate_1", LinesGraphicItem.jvm_addRotate_1)

LinesGraphicItem.jvm_setAngle_1 <- function(this, angle) {
        JR.send(this, "jm_setRotate_1", Math.jm_toRadians_1(angle))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_setAngle_1", LinesGraphicItem.jvm_setAngle_1)

LinesGraphicItem.jvm_addAngle_1 <- function(this, angle) {
        JR.send(this, "jm_setRotate_1", this$theta + Math.jm_toRadians_1(angle))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_addAngle_1", LinesGraphicItem.jvm_addAngle_1)

LinesGraphicItem.jvm_getTreeNode_0 <- function(this) {
        return(this$treeNode)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_getTreeNode_0", LinesGraphicItem.jvm_getTreeNode_0)

LinesGraphicItem.jvm_getName_0 <- function(this) {
        return(LinesGraphicItem.jstatic_NAME())
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_getName_0", LinesGraphicItem.jvm_getName_0)

LinesGraphicItem.jm_getStaticName_0 <- function() {
        return(LinesGraphicItem.jstatic_NAME())
}

LinesGraphicItem.jvm_addPoint_1 <- function(this, jp1) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_addPoint_1", LinesGraphicItem.jvm_addPoint_1)

LinesGraphicItem.jvm_removePoint_0 <- function(this) {
        point <- NULL
        if (JR.send(this$points, "jm_getSize_0") > 0) {
            lastPoint <- JR.i32(JR.send(this$points, "jm_getSize_0") - 1)
            point <- JR.send(JR.send(this$points, "jm_getPoints_0"), "jm_removeAt_1", lastPoint)
            index <- JR.i32(JR.send(this$pointTreeNodeVector, "jm_size_0") - 1)
            if (index > 0) {
                JR.send(this$treeNode, "jm_remove_1", JR.send(this$pointTreeNodeVector, "jm_get_1", index))
                JR.send(this$pointTreeNodeVector, "jm_remove_1", index)
            }
        }
        return(point)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_removePoint_0", LinesGraphicItem.jvm_removePoint_0)

LinesGraphicItem.jvm_isActive_0 <- function(this) {
        return(this$active)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_isActive_0", LinesGraphicItem.jvm_isActive_0)

LinesGraphicItem.jvm_deactivate_0 <- function(this) {
        this$active <- FALSE
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_deactivate_0", LinesGraphicItem.jvm_deactivate_0)

LinesGraphicItem.jvm_activate_0 <- function(this) {
        this$active <- TRUE
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_activate_0", LinesGraphicItem.jvm_activate_0)

LinesGraphicItem.jvm_duplicatePoints_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            point <- JR.send(list, "jm_get_1", index)
            if (!is.null(point)) {
                JR.send(JR.send(this$points, "jm_getPoints_0"), "jm_add_1", JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0")))
                JR.send(this$pointTreeNodeVector, "jm_add_1", DefaultMutableTreeNode.jnew_1(JR.toString(point)))
                JR.send(this$treeNode, "jm_add_1", JR.send(this$pointTreeNodeVector, "jm_get_1", JR.i32(JR.send(this$pointTreeNodeVector, "jm_size_0") - 1)))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_duplicatePoints_1", LinesGraphicItem.jvm_duplicatePoints_1)

LinesGraphicItem.jvm_duplicate_0 <- function(this) {
        linesGraphicItem <- LinesGraphicItem.jnew_0()
        JR.send(linesGraphicItem, "jm_duplicatePoints_1", JR.send(this$points, "jm_getPoints_0"))
        JR.send(linesGraphicItem, "jm_deactivate_0")
        return(linesGraphicItem)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_duplicate_0", LinesGraphicItem.jvm_duplicate_0)

LinesGraphicItem.jvm_getAngle_0 <- function(this) {
        return(Math.jm_toDegrees_1(this$theta))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_getAngle_0", LinesGraphicItem.jvm_getAngle_0)

LinesGraphicItem.jvm_setFulcrumPoint_1 <- function(this, point) {
        this$fulcrumPoint <- point
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_setFulcrumPoint_1", LinesGraphicItem.jvm_setFulcrumPoint_1)

LinesGraphicItem.jvm_paint_5 <- function(this, g, canvasAngle, dimension, x, y) {
        jcaught1 <- tryCatch({
            graphics <- g
            JR.send(graphics, "jm_setColor_1", JR.send(this, "jm_getColor_0"))
            JR.send(graphics, "jm_setStroke_1", BasicStroke.jnew_1(x))
            if (JR.send(this, "jm_isActive_0") && !is.null(this$currentMousePoint)) {
                JR.send(JR.send(this$points, "jm_getPoints_0"), "jm_add_1", this$currentMousePoint)
            }
            tempPointVector <- JR.send(PointsUtil.jm_getInstance_0(), "jm_doTransforms_3", JR.send(this$points, "jm_getPoints_0"), canvasAngle, JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(dimension, "jm_getWidth_0"), JR.send(dimension, "jm_getHeight_0")))
            if (JR.send(this, "jm_isActive_0") && !is.null(this$currentMousePoint)) {
                this$currentMousePoint <- JR.send(JR.send(this$points, "jm_getPoints_0"), "jm_removeAt_1", JR.i32(JR.send(this$points, "jm_getSize_0") - 1))
            }
            size <- JR.send(tempPointVector, "jm_size_0")
            firstPoint <- NULL
            if (size > 0) {
                firstPoint <- JR.send(tempPointVector, "jm_get_1", 0)
            }
            {
                index <- 1
                while (index < size) {
                secondPoint <- JR.send(tempPointVector, "jm_get_1", index)
                JR.send(graphics, "jm_drawLine_4", JR.i32((JR.imul(JR.send(firstPoint, "jm_getX_0"), x)) - (JR.idiv(x, 4))), JR.i32((JR.imul(JR.send(firstPoint, "jm_getY_0"), y)) - (JR.idiv(y, 4))), JR.i32((JR.imul(JR.send(secondPoint, "jm_getX_0"), x)) - (JR.idiv(x, 4))), JR.i32((JR.imul(JR.send(secondPoint, "jm_getY_0"), y)) - (JR.idiv(y, 4))))
                firstPoint <- secondPoint
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "mouseMoved", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_paint_5", LinesGraphicItem.jvm_paint_5)

LinesGraphicItem.jvm_toDom_1 <- function(this, canvasDom) {
        return(JR.send(PointsDomUtil.jm_getInstance_0(), "jm_toDom_2", canvasDom, JR.send(this$points, "jm_getPoints_0")))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_toDom_1", LinesGraphicItem.jvm_toDom_1)

LinesGraphicItem.jvm_isValid_0 <- function(this) {
        return(JR.send(this$points, "jm_isValid_0"))
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_isValid_0", LinesGraphicItem.jvm_isValid_0)

LinesGraphicItem.jvm_getPointsInterface_0 <- function(this) {
        return(this$points)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_getPointsInterface_0", LinesGraphicItem.jvm_getPointsInterface_0)

LinesGraphicItem.jvm_setPointsInterface_1 <- function(this, points) {
        this$points <- points
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_setPointsInterface_1", LinesGraphicItem.jvm_setPointsInterface_1)

LinesGraphicItem.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_getColor_0", LinesGraphicItem.jvm_getColor_0)

LinesGraphicItem.jvm_setColor_1 <- function(this, color) {
        this$color <- color
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_setColor_1", LinesGraphicItem.jvm_setColor_1)

LinesGraphicItem.jvm_mouseClicked_3 <- function(this, mouseEvent, x, y) {
        jcaught1 <- tryCatch({
            mousePoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.get(JR.send(mouseEvent, "jm_getPoint_0"), "x"), JR.get(JR.send(mouseEvent, "jm_getPoint_0"), "y"))
            if (JR.same((JR.band(JR.send(mouseEvent, "jm_getModifiers_0"), JR.get(mouseEvent, "BUTTON1_MASK"))), JR.get(mouseEvent, "BUTTON1_MASK"))) {
                point <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.idiv(JR.send(mousePoint, "jm_getX_0"), x), JR.idiv(JR.send(mousePoint, "jm_getY_0"), y))
                JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", JR.concat("Line Point Added: ", JR.str(JR.toString(point))))
                JR.send(this, "jm_addPoint_1", point)
            } else if (JR.same((JR.band(JR.send(mouseEvent, "jm_getModifiers_0"), JR.get(mouseEvent, "BUTTON3_MASK"))), JR.get(mouseEvent, "BUTTON3_MASK"))) {
                JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Line Point Removed")
                JR.send(this, "jm_removePoint_0")
            }
            this$currentMousePoint <- mousePoint
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "mouseMoved", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseClicked_3", LinesGraphicItem.jvm_mouseClicked_3)

LinesGraphicItem.jvm_mouseEntered_1 <- function(this, mouseEvent) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseEntered_1", LinesGraphicItem.jvm_mouseEntered_1)

LinesGraphicItem.jvm_mouseExited_1 <- function(this, mouseEvent) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseExited_1", LinesGraphicItem.jvm_mouseExited_1)

LinesGraphicItem.jvm_mousePressed_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mousePressed_3", LinesGraphicItem.jvm_mousePressed_3)

LinesGraphicItem.jvm_mouseReleased_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseReleased_3", LinesGraphicItem.jvm_mouseReleased_3)

LinesGraphicItem.jvm_mouseDragged_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseDragged_3", LinesGraphicItem.jvm_mouseDragged_3)

LinesGraphicItem.jvm_mouseMoved_3 <- function(this, mouseEvent, x, y) {
        jcaught1 <- tryCatch({
            mousePoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.get(JR.send(mouseEvent, "jm_getPoint_0"), "x"), JR.get(JR.send(mouseEvent, "jm_getPoint_0"), "y"))
            point <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.idiv(JR.send(mousePoint, "jm_getX_0"), x), JR.idiv(JR.send(mousePoint, "jm_getY_0"), y))
            this$currentMousePoint <- point
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "mouseMoved", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_mouseMoved_3", LinesGraphicItem.jvm_mouseMoved_3)

LinesGraphicItem.jvm_keyPressed_1 <- function(this, keyEvent) {
        jcaught1 <- tryCatch({
            keyCode <- JR.send(keyEvent, "jm_getKeyCode_0")
            if (JR.same(keyCode, JR.get(keyEvent, "VK_ESCAPE"))) {
                JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Deactivated")
                JR.send(this, "jm_deactivate_0")
            } else if (JR.same(keyCode, JR.get(keyEvent, "VK_UP"))) {
                JR.send(this, "jm_translate_2", 0, JR.i32(-1))
            } else if (JR.same(keyCode, JR.get(keyEvent, "VK_DOWN"))) {
                JR.send(this, "jm_translate_2", 0, 1)
            } else if (JR.same(keyCode, JR.get(keyEvent, "VK_LEFT"))) {
                JR.send(this, "jm_translate_2", JR.i32(-1), 0)
            } else if (JR.same(keyCode, JR.get(keyEvent, "VK_RIGHT"))) {
                JR.send(this, "jm_translate_2", 1, 0)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "KEY_PRESSED"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_keyPressed_1", LinesGraphicItem.jvm_keyPressed_1)

LinesGraphicItem.jvm_keyReleased_1 <- function(this, keyEvent) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_keyReleased_1", LinesGraphicItem.jvm_keyReleased_1)

LinesGraphicItem.jvm_keyTyped_1 <- function(this, keyEvent) {
}
JR.defineMethod(LinesGraphicItem.jclass, "jm_keyTyped_1", LinesGraphicItem.jvm_keyTyped_1)



