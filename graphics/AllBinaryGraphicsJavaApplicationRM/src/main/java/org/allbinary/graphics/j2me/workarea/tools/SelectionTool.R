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

SelectionTool.jclass <- JR.newClass("SelectionTool", function() JObject.jclass, function() list(GraphicItemInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, canvasJPanel = NULL, active = FALSE, controlIdDown = FALSE, rectColor = NULL, startPoint = NULL, endPoint = NULL), FALSE)
SelectionTool.jcell_NAME <- NULL
SelectionTool.jclinitDone <- FALSE
SelectionTool.jclinit <- function() {
    if (!SelectionTool.jclinitDone) {
        SelectionTool.jclinitDone <<- TRUE
        SelectionTool.jcell_NAME <<- "Selection Tool"
    }
    invisible(NULL)
}
SelectionTool.jstatic_NAME <- function() { SelectionTool.jclinit(); SelectionTool.jcell_NAME }
SelectionTool.jsetstatic_NAME <- function(jvalue) { SelectionTool.jclinit(); SelectionTool.jcell_NAME <<- jvalue; invisible(jvalue) }

SelectionTool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$active <- TRUE
    invisible(NULL)
    this$rectColor <- Color.jnew_1(JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0"))
    this$startPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$endPoint <- this$startPoint
    invisible(NULL)
}

SelectionTool.jinit_1 <- function(this, canvasJPanel) {
    JObject.jinit_0(this)
    SelectionTool.jfields(this)
        this$canvasJPanel <- canvasJPanel
    invisible(this)
}
SelectionTool.jnew_1 <- function(jp1) { this <- JR.newObject(SelectionTool.jclass); SelectionTool.jinit_1(this, jp1); this }

SelectionTool.jvm_setColor_1 <- function(this, color) {
}
JR.defineMethod(SelectionTool.jclass, "jm_setColor_1", SelectionTool.jvm_setColor_1)

SelectionTool.jvm_getTreeNode_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectionTool.jclass, "jm_getTreeNode_0", SelectionTool.jvm_getTreeNode_0)

SelectionTool.jvm_getPointsInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectionTool.jclass, "jm_getPointsInterface_0", SelectionTool.jvm_getPointsInterface_0)

SelectionTool.jvm_setPointsInterface_1 <- function(this, points) {
}
JR.defineMethod(SelectionTool.jclass, "jm_setPointsInterface_1", SelectionTool.jvm_setPointsInterface_1)

SelectionTool.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SelectionTool.jclass, "jm_isValid_0", SelectionTool.jvm_isValid_0)

SelectionTool.jvm_isActive_0 <- function(this) {
        return(this$active)
}
JR.defineMethod(SelectionTool.jclass, "jm_isActive_0", SelectionTool.jvm_isActive_0)

SelectionTool.jvm_deactivate_0 <- function(this) {
}
JR.defineMethod(SelectionTool.jclass, "jm_deactivate_0", SelectionTool.jvm_deactivate_0)

SelectionTool.jvm_activate_0 <- function(this) {
}
JR.defineMethod(SelectionTool.jclass, "jm_activate_0", SelectionTool.jvm_activate_0)

SelectionTool.jvm_setFulcrumPoint_1 <- function(this, point) {
}
JR.defineMethod(SelectionTool.jclass, "jm_setFulcrumPoint_1", SelectionTool.jvm_setFulcrumPoint_1)

SelectionTool.jvm_translate_2 <- function(this, x, y) {
}
JR.defineMethod(SelectionTool.jclass, "jm_translate_2", SelectionTool.jvm_translate_2)

SelectionTool.jvm_setRotate_1 <- function(this, theta) {
}
JR.defineMethod(SelectionTool.jclass, "jm_setRotate_1", SelectionTool.jvm_setRotate_1)

SelectionTool.jvm_addRotate_1 <- function(this, theta) {
}
JR.defineMethod(SelectionTool.jclass, "jm_addRotate_1", SelectionTool.jvm_addRotate_1)

SelectionTool.jvm_setAngle_1 <- function(this, angle) {
}
JR.defineMethod(SelectionTool.jclass, "jm_setAngle_1", SelectionTool.jvm_setAngle_1)

SelectionTool.jvm_addAngle_1 <- function(this, angle) {
}
JR.defineMethod(SelectionTool.jclass, "jm_addAngle_1", SelectionTool.jvm_addAngle_1)

SelectionTool.jvm_getAngle_0 <- function(this) {
        return(0)
}
JR.defineMethod(SelectionTool.jclass, "jm_getAngle_0", SelectionTool.jvm_getAngle_0)

SelectionTool.jvm_makeSelection_0 <- function(this) {
        xRect <- JR.send(this, "jm_getXRect_0")
        xRect2 <- JR.i32(Math.jm_abs_1(JR.i32(JR.send(this$endPoint, "jm_getX_0") - JR.send(this$startPoint, "jm_getX_0"))) + xRect)
        yRect <- JR.send(this, "jm_getYRect_0")
        yRect2 <- JR.i32(Math.jm_abs_1(JR.i32(JR.send(this$endPoint, "jm_getY_0") - JR.send(this$startPoint, "jm_getY_0"))) + yRect)
        hashMap <- JR.send(this$canvasJPanel, "jm_getGraphicItemHashMap_0")
        graphicItemArray <- JR.send(JR.send(hashMap, "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(hashMap, "jm_get_1", JR.aget(graphicItemArray, index))
            if (JR.same(JR.send(item, "jm_getName_0"), LinesGraphicItem.jm_getStaticName_0())) {
                if (RectangleCollisionPointUtil.jm_allPointsInsideCell_7(xRect, yRect, xRect2, yRect2, JR.send(JR.send(item, "jm_getPointsInterface_0"), "jm_getPoints_0"), JR.send(this$canvasJPanel, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this$canvasJPanel, "jm_getYPixelsPerWorkAreaPixel_0"))) {
                    JR.send(item, "jm_setColor_1", Color.jstatic_YELLOW())
                    JR.send(item, "jm_activate_0")
                } else if (!this$controlIdDown) {
                    JR.send(item, "jm_setColor_1", Color.jstatic_WHITE())
                    JR.send(item, "jm_deactivate_0")
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(SelectionTool.jclass, "jm_makeSelection_0", SelectionTool.jvm_makeSelection_0)

SelectionTool.jvm_getXRect_0 <- function(this) {
        xDiff <- JR.i32(JR.send(this$endPoint, "jm_getX_0") - JR.send(this$startPoint, "jm_getX_0"))
        xRect <- JR.send(this$startPoint, "jm_getX_0")
        if (xDiff < 0) {
            xRect <- JR.send(this$endPoint, "jm_getX_0")
        }
        return(xRect)
}
JR.defineMethod(SelectionTool.jclass, "jm_getXRect_0", SelectionTool.jvm_getXRect_0)

SelectionTool.jvm_getYRect_0 <- function(this) {
        yDiff <- JR.i32(JR.send(this$endPoint, "jm_getY_0") - JR.send(this$startPoint, "jm_getY_0"))
        yRect <- JR.send(this$startPoint, "jm_getY_0")
        if (yDiff < 0) {
            yRect <- JR.send(this$endPoint, "jm_getY_0")
        }
        return(yRect)
}
JR.defineMethod(SelectionTool.jclass, "jm_getYRect_0", SelectionTool.jvm_getYRect_0)

SelectionTool.jvm_paint_5 <- function(this, g, canvasAngle, dimension, x, y) {
        JR.send(g, "jm_setColor_1", this$rectColor)
        xRect <- JR.send(this, "jm_getXRect_0")
        width <- Math.jm_abs_1(JR.i32(JR.send(this$endPoint, "jm_getX_0") - JR.send(this$startPoint, "jm_getX_0")))
        yRect <- JR.send(this, "jm_getYRect_0")
        height <- Math.jm_abs_1(JR.i32(JR.send(this$endPoint, "jm_getY_0") - JR.send(this$startPoint, "jm_getY_0")))
        JR.send(g, "jm_drawRect_4", xRect, yRect, width, height)
}
JR.defineMethod(SelectionTool.jclass, "jm_paint_5", SelectionTool.jvm_paint_5)

SelectionTool.jvm_toDom_1 <- function(this, canvasDom) {
        return(NULL)
}
JR.defineMethod(SelectionTool.jclass, "jm_toDom_1", SelectionTool.jvm_toDom_1)

SelectionTool.jvm_removePoint_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectionTool.jclass, "jm_removePoint_0", SelectionTool.jvm_removePoint_0)

SelectionTool.jvm_addPoint_1 <- function(this, point) {
}
JR.defineMethod(SelectionTool.jclass, "jm_addPoint_1", SelectionTool.jvm_addPoint_1)

SelectionTool.jvm_getName_0 <- function(this) {
        return(SelectionTool.jstatic_NAME())
}
JR.defineMethod(SelectionTool.jclass, "jm_getName_0", SelectionTool.jvm_getName_0)

SelectionTool.jm_getStaticName_0 <- function() {
        return(SelectionTool.jstatic_NAME())
}

SelectionTool.jvm_mouseClicked_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseClicked_3", SelectionTool.jvm_mouseClicked_3)

SelectionTool.jvm_mouseMoved_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseMoved_3", SelectionTool.jvm_mouseMoved_3)

SelectionTool.jvm_mouseEntered_1 <- function(this, mouseEvent) {
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseEntered_1", SelectionTool.jvm_mouseEntered_1)

SelectionTool.jvm_mouseExited_1 <- function(this, mouseEvent) {
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseExited_1", SelectionTool.jvm_mouseExited_1)

SelectionTool.jvm_mousePressed_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_PRESSED"))
        this$startPoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(mouseEvent, "jm_getX_0"), JR.send(mouseEvent, "jm_getY_0"))
        this$endPoint <- this$startPoint
}
JR.defineMethod(SelectionTool.jclass, "jm_mousePressed_3", SelectionTool.jvm_mousePressed_3)

SelectionTool.jvm_mouseReleased_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_RELEASED"))
        this$endPoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(mouseEvent, "jm_getX_0"), JR.send(mouseEvent, "jm_getY_0"))
        this$active <- FALSE
        JR.send(this, "jm_makeSelection_0")
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseReleased_3", SelectionTool.jvm_mouseReleased_3)

SelectionTool.jvm_mouseDragged_3 <- function(this, mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        this$endPoint <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(mouseEvent, "jm_getX_0"), JR.send(mouseEvent, "jm_getY_0"))
}
JR.defineMethod(SelectionTool.jclass, "jm_mouseDragged_3", SelectionTool.jvm_mouseDragged_3)

SelectionTool.jvm_keyPressed_1 <- function(this, keyEvent) {
        if (JR.same(JR.send(keyEvent, "jm_getKeyCode_0"), JR.get(keyEvent, "VK_CONTROL"))) {
            this$controlIdDown <- TRUE
        }
}
JR.defineMethod(SelectionTool.jclass, "jm_keyPressed_1", SelectionTool.jvm_keyPressed_1)

SelectionTool.jvm_keyReleased_1 <- function(this, keyEvent) {
        if (JR.same(JR.send(keyEvent, "jm_getKeyCode_0"), JR.get(keyEvent, "VK_CONTROL"))) {
            this$controlIdDown <- FALSE
        }
}
JR.defineMethod(SelectionTool.jclass, "jm_keyReleased_1", SelectionTool.jvm_keyReleased_1)

SelectionTool.jvm_keyTyped_1 <- function(this, keyEvent) {
}
JR.defineMethod(SelectionTool.jclass, "jm_keyTyped_1", SelectionTool.jvm_keyTyped_1)

SelectionTool.jvm_duplicate_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectionTool.jclass, "jm_duplicate_0", SelectionTool.jvm_duplicate_0)



