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

CanvasJPanel.jclass <- JR.newClass("CanvasJPanel", function() JPanel.jclass, function() list(MouseListener.jclass, MouseMotionListener.jclass, KeyListener.jclass, MyGraphicItemEventListener.jclass),
    list(logUtil = NULL, guiLog = NULL, gameInputStrings = NULL, selectedTool = NULL, graphicItemHashMap = NULL, canvasDimension = NULL, angle = 0, canvasTreeNode = NULL, frameLabel = NULL, workAreaJTreeJPanel = NULL, grid = NULL), FALSE)
CanvasJPanel.jcell_frame <- 0
CanvasJPanel.jcell_gridColor <- NULL
CanvasJPanel.jcell_backgroundColor <- NULL
CanvasJPanel.jclinitDone <- FALSE
CanvasJPanel.jclinit <- function() {
    if (!CanvasJPanel.jclinitDone) {
        CanvasJPanel.jclinitDone <<- TRUE
        CanvasJPanel.jcell_frame <<- 0
        CanvasJPanel.jcell_gridColor <<- Color.jnew_1(JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), "jm_intValue_0"))
        CanvasJPanel.jcell_backgroundColor <<- Color.jnew_1(JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "CLEAR_COLOR"), "jm_intValue_0"))
    }
    invisible(NULL)
}
CanvasJPanel.jstatic_frame <- function() { CanvasJPanel.jclinit(); CanvasJPanel.jcell_frame }
CanvasJPanel.jsetstatic_frame <- function(jvalue) { CanvasJPanel.jclinit(); CanvasJPanel.jcell_frame <<- jvalue; invisible(jvalue) }
CanvasJPanel.jstatic_gridColor <- function() { CanvasJPanel.jclinit(); CanvasJPanel.jcell_gridColor }
CanvasJPanel.jsetstatic_gridColor <- function(jvalue) { CanvasJPanel.jclinit(); CanvasJPanel.jcell_gridColor <<- jvalue; invisible(jvalue) }
CanvasJPanel.jstatic_backgroundColor <- function() { CanvasJPanel.jclinit(); CanvasJPanel.jcell_backgroundColor }
CanvasJPanel.jsetstatic_backgroundColor <- function(jvalue) { CanvasJPanel.jclinit(); CanvasJPanel.jcell_backgroundColor <<- jvalue; invisible(jvalue) }

CanvasJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$guiLog <- GuiLog.jm_getInstance_0()
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    this$selectedTool <- NULL
    invisible(NULL)
    invisible(NULL)
    this$angle <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CanvasJPanel.jinit_4 <- function(this, workAreaJTreeJPanel, dimension, x, y) {
    JPanel.jinit_0(this)
    CanvasJPanel.jfields(this)
        this$grid <- Grid.jnew_0()
        jcaught1 <- tryCatch({
            this$workAreaJTreeJPanel <- workAreaJTreeJPanel
            JR.send(this, "jm_initComponents_0")
            JR.send(this, "jm_initMyComponents_0")
            JR.send(this, "jm_setSize_1", dimension)
            JR.send(this, "jm_setCanvasSize_2", x, y)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_GRAPHICSCREATION())) {
                JR.send(this$guiLog, "jm_put_4", "Constructor Error", this, "contructor", e)
            }
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CanvasJPanel.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CanvasJPanel.jclass); CanvasJPanel.jinit_4(this, jp1, jp2, jp3, jp4); this }

CanvasJPanel.jinit_3 <- function(this, workAreaJTreeJPanel, dimension, canvasDom) {
    JPanel.jinit_0(this)
    CanvasJPanel.jfields(this)
        this$grid <- Grid.jnew_1(JR.send(canvasDom, "jm_getGrid_0"))
        jcaught1 <- tryCatch({
            this$workAreaJTreeJPanel <- workAreaJTreeJPanel
            JR.send(this, "jm_initComponents_0")
            JR.send(this, "jm_initMyComponents_0")
            JR.send(this, "jm_setSize_1", dimension)
            JR.send(this, "jm_setCanvasSize_2", JR.send(JR.send(canvasDom, "jm_getDimension_0"), "jm_getWidth_0"), JR.send(JR.send(canvasDom, "jm_getDimension_0"), "jm_getHeight_0"))
            this$graphicItemHashMap <- JR.send(canvasDom, "jm_getGraphicItemHashMap_0")
            graphicItemArray <- JR.send(JR.send(this$graphicItemHashMap, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(graphicItemArray)
            {
                index <- 0
                while (index < size) {
                graphicItemTreeNode <- JR.aget(graphicItemArray, index)
                JR.send(this$canvasTreeNode, "jm_add_1", graphicItemTreeNode)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_repaint_0")
            JR.send(this, "jm_setAngle_1", JR.send(canvasDom, "jm_getAngle_0"))
            JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
            JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
            JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_GRAPHICSCREATION())) {
                JR.send(this$guiLog, "jm_put_4", "Constructor Error", this, "contructor", e)
            }
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CanvasJPanel.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CanvasJPanel.jclass); CanvasJPanel.jinit_3(this, jp1, jp2, jp3); this }

CanvasJPanel.jvm_initMyComponents_0 <- function(this) {
        this$frameLabel <- CanvasTreeLabel.jnew_1(JR.concat("FrameLabel", JR.str(JR.toString(CanvasJPanel.jstatic_frame()))))
        this$canvasTreeNode <- DefaultMutableTreeNode.jnew_1(this$frameLabel)
        CanvasJPanel.jsetstatic_frame(JR.i32(CanvasJPanel.jstatic_frame() + 1))
        JR.send(this$workAreaJTreeJPanel, "jm_add_1", JR.send(this, "jm_getTreeNode_0"))
        this$graphicItemHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.set(this$grid, "grid", JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", 0, 0))
        JR.send(this, "jm_setCanvasDimension_1", IntegerDimension.jnew_2(0, 0))
        this$selectedTool <- NULL
        JR.send(this, "jm_addKeyListener_1", this)
        JR.send(this, "jm_addMouseListener_1", this)
        JR.send(this, "jm_addMouseMotionListener_1", this)
        MyGraphicItemEventService.jm_addListener_1(this)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_initMyComponents_0", CanvasJPanel.jvm_initMyComponents_0)

CanvasJPanel.jvm_getTreeNode_0 <- function(this) {
        return(this$canvasTreeNode)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getTreeNode_0", CanvasJPanel.jvm_getTreeNode_0)

CanvasJPanel.jvm_initComponents_0 <- function(this) {
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_initComponents_0", CanvasJPanel.jvm_initComponents_0)

CanvasJPanel.jvm_setCanvasSize_2 <- function(this, x, y) {
        JR.set(this$grid, "isGridPossible", TRUE)
        if (x <= 0) {
            JR.set(this$grid, "isGridPossible", FALSE)
            JR.throw(GraphicsException.jnew_3(JR.concat("X Size Error: ", JR.str(x)), this, "setWorkAreaSize"))
        }
        if (y <= 0) {
            JR.set(this$grid, "isGridPossible", FALSE)
            JR.throw(GraphicsException.jnew_3(JR.concat("Y Size Error: ", JR.str(y)), this, "setWorkAreaSize"))
        }
        if (x > JR.send(this, "jm_getWidth_0")) {
            JR.set(this$grid, "isGridPossible", FALSE)
        }
        if (y > JR.send(this, "jm_getHeight_0")) {
            JR.set(this$grid, "isGridPossible", FALSE)
        }
        JR.send(this, "jm_setCanvasDimension_1", IntegerDimension.jnew_2(x, y))
        JR.set(this$grid, "isChanged", TRUE)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setCanvasSize_2", CanvasJPanel.jvm_setCanvasSize_2)

CanvasJPanel.jvm_setGrid_1 <- function(this, point) {
        JR.send(this, "jm_setGrid_2", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setGrid_1", CanvasJPanel.jvm_setGrid_1)

CanvasJPanel.jvm_setGrid_2 <- function(this, xSize, ySize) {
        jcaught1 <- tryCatch({
            if (xSize >= JR.idiv(JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0"), 2) || xSize < 1) {
                JR.throw(GraphicsException.jnew_3(JR.concat(JR.str(JR.concat(JR.str(JR.concat("X Size Error: ", JR.str(xSize))), " WorkArea X: ")), JR.str(JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0"))), this, "setGrid"))
            }
            if (ySize >= JR.idiv(JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getHeight_0"), 2) || ySize < 1) {
                JR.throw(GraphicsException.jnew_3(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Y Size Error", JR.str(ySize))), " WorkArea Y: ")), JR.str(JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getHeight_0"))), this, "setGrid"))
            }
            JR.set(this$grid, "grid", JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", xSize, ySize))
            JR.set(this$grid, "isChanged", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setGrid_2", CanvasJPanel.jvm_setGrid_2)

CanvasJPanel.jvm_setDefaultGrid_0 <- function(this) {
        xPixelsPerWorkAreaPixel <- JR.idiv(JR.send(this, "jm_getWidth_0"), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0"))
        yPixelsPerWorkAreaPixel <- JR.idiv(JR.send(this, "jm_getHeight_0"), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getHeight_0"))
        JR.send(this, "jm_setGrid_2", 1, 1)
        JR.set(this$grid, "isChanged", TRUE)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setDefaultGrid_0", CanvasJPanel.jvm_setDefaultGrid_0)

CanvasJPanel.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getAngle_0", CanvasJPanel.jvm_getAngle_0)

CanvasJPanel.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setAngle_1", CanvasJPanel.jvm_setAngle_1)

CanvasJPanel.jvm_addAngle_1 <- function(this, angle) {
        JR.send(this, "jm_setAngle_1", this$angle + angle)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_addAngle_1", CanvasJPanel.jvm_addAngle_1)

CanvasJPanel.jvm_explodeAll_0 <- function(this) {
        newPoints <- BasicArrayListD.jnew_0()
        graphicItemArray <- JR.send(JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            graphicItemNode <- JR.aget(graphicItemArray, index)
            graphicItem <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", graphicItemNode)
            if (JR.same(JR.send(graphicItem, "jm_getName_0"), LinesGraphicItem.jm_getStaticName_0())) {
                while (JR.send(JR.send(graphicItem, "jm_getPointsInterface_0"), "jm_getSize_0") > 2) {
                    newGraphicItem <- JR.send(JR.send(GraphicItemFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(graphicItem, "jm_getName_0")), "jm_getInstance_1", this)
                    pointOne <- GPoint.jm_getInstance_1(JR.send(graphicItem, "jm_removePoint_0"))
                    pointTwo <- GPoint.jm_getInstance_1(JR.send(graphicItem, "jm_removePoint_0"))
                    if (!is.null(pointOne) && !is.null(pointTwo)) {
                        JR.send(newGraphicItem, "jm_addPoint_1", pointOne)
                        JR.send(newGraphicItem, "jm_addPoint_1", pointTwo)
                    }
                    JR.send(newPoints, "jm_add_1", newGraphicItem)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        size2 <- JR.send(newPoints, "jm_size_0")
        {
            index <- 0
            while (index < size2) {
            newGraphicItem <- JR.send(newPoints, "jm_get_1", index)
            JR.send(this$canvasTreeNode, "jm_add_1", JR.send(newGraphicItem, "jm_getTreeNode_0"))
            JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_put_2", JR.send(newGraphicItem, "jm_getTreeNode_0"), newGraphicItem)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
        JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
        JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_explodeAll_0", CanvasJPanel.jvm_explodeAll_0)

CanvasJPanel.jvm_explode_2 <- function(this, howMuch, explosionType) {
        graphicItemArray <- JR.send(JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", JR.aget(graphicItemArray, index))
            basicArrayList <- JR.send(VectorExplosionGenerator.jm_getInstance_0(), "jm_createList_3", JR.send(JR.send(item, "jm_getPointsInterface_0"), "jm_getPoints_0"), howMuch, JR.get(VectorExplosionGenerator.jm_getInstance_0(), "RANDOM"))
            newPoints <- Points.jnew_0()
            JR.send(newPoints, "jm_addPoints_1", basicArrayList)
            JR.send(item, "jm_setPointsInterface_1", newPoints)
            angleDelta <- JR.send(RandomRotationFactory.jm_getInstance_0(), "jm_getNextRandomAngle_1", howMuch)
            JR.send(item, "jm_setAngle_1", angleDelta)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_explode_2", CanvasJPanel.jvm_explode_2)

CanvasJPanel.jvm_mirror_0 <- function(this) {
        width <- JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0")
        graphicItemArray <- JR.send(JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", JR.aget(graphicItemArray, index))
            basicArrayList <- JR.send(VectorMirrorGenerator.jm_getInstance_0(), "jm_getInstance_2", JR.send(JR.send(item, "jm_getPointsInterface_0"), "jm_getPoints_0"), width)
            newPoints <- Points.jnew_0()
            JR.send(newPoints, "jm_addPoints_1", basicArrayList)
            JR.send(item, "jm_setPointsInterface_1", newPoints)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mirror_0", CanvasJPanel.jvm_mirror_0)

CanvasJPanel.jvm_center_0 <- function(this) {
        JR.send(VectorCenterGenerator.jnew_0(), "jm_transform_1", JR.send(this, "jm_getGraphicItemHashMap_0"))
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_center_0", CanvasJPanel.jvm_center_0)

CanvasJPanel.jvm_setNewTool_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Tool Selected")
            this$selectedTool <- JR.send(JR.send(ToolFactory.jm_getInstance_0(), "jm_getSelectedToolFactory_0"), "jm_getInstance_1", this)
            newNode <- JR.send(this$selectedTool, "jm_getTreeNode_0")
            JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_put_2", newNode, this$selectedTool)
            JR.send(this$canvasTreeNode, "jm_add_1", newNode)
            if (is.null(JR.send(this, "jm_getSelectedTool_0"))) {
                JR.throw(GraphicsException.jnew_3("No Tool Selected", this, "setSelectedTool"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setNewTool_0", CanvasJPanel.jvm_setNewTool_0)

CanvasJPanel.jvm_duplicateGraphicItem_1 <- function(this, graphicItem) {
        graphicItemClone <- JR.send(graphicItem, "jm_duplicate_0")
        JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_put_2", JR.send(graphicItemClone, "jm_getTreeNode_0"), graphicItemClone)
        JR.send(this$canvasTreeNode, "jm_add_1", JR.send(graphicItemClone, "jm_getTreeNode_0"))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_duplicateGraphicItem_1", CanvasJPanel.jvm_duplicateGraphicItem_1)

CanvasJPanel.jvm_duplicateGraphicItemHashMap_1 <- function(this, hashMap) {
        mutableTreeNodeArray <- JR.send(JR.send(hashMap, "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(mutableTreeNodeArray)
        {
            index <- 0
            while (index < size) {
            treeNode <- JR.aget(mutableTreeNodeArray, index)
            graphicItem <- JR.send(hashMap, "jm_get_1", treeNode)
            JR.send(this, "jm_duplicateGraphicItem_1", graphicItem)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_duplicateGraphicItemHashMap_1", CanvasJPanel.jvm_duplicateGraphicItemHashMap_1)

CanvasJPanel.jvm_getGraphicItemHashMap_0 <- function(this) {
        return(this$graphicItemHashMap)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getGraphicItemHashMap_0", CanvasJPanel.jvm_getGraphicItemHashMap_0)

CanvasJPanel.jvm_getXPixelsPerWorkAreaPixel_0 <- function(this) {
        x <- JR.idiv(JR.imul(JR.send(JR.get(JR.send(this, "jm_getGrid_0"), "grid"), "jm_getX_0"), (JR.i32(JR.send(this, "jm_getWidth_0") - 10))), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0"))
        if (JR.send(JR.send(this, "jm_getGrid_0"), "jm_getZoom_0") == 1) {
            return(1)
        } else {
            return(x)
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getXPixelsPerWorkAreaPixel_0", CanvasJPanel.jvm_getXPixelsPerWorkAreaPixel_0)

CanvasJPanel.jvm_getYPixelsPerWorkAreaPixel_0 <- function(this) {
        y <- JR.idiv(JR.imul(JR.send(JR.get(JR.send(this, "jm_getGrid_0"), "grid"), "jm_getY_0"), (JR.i32(JR.send(this, "jm_getHeight_0") - 10))), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getHeight_0"))
        if (JR.send(JR.send(this, "jm_getGrid_0"), "jm_getZoom_0") == 1) {
            return(1)
        } else {
            return(y)
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getYPixelsPerWorkAreaPixel_0", CanvasJPanel.jvm_getYPixelsPerWorkAreaPixel_0)

CanvasJPanel.jvm_getSelectedTool_0 <- function(this) {
        return(this$selectedTool)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getSelectedTool_0", CanvasJPanel.jvm_getSelectedTool_0)

CanvasJPanel.jvm_drawItems_1 <- function(this, graphics) {
        angleDouble <- this$angle
        graphicItemArray <- JR.send(JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", JR.aget(graphicItemArray, index))
            JR.send(item, "jm_paint_5", graphics, angleDouble, JR.send(this, "jm_getCanvasDimension_0"), JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_drawItems_1", CanvasJPanel.jvm_drawItems_1)

CanvasJPanel.jvm_drawGrid_1 <- function(this, graphics) {
        xAdjust <- JR.idiv((JR.irem(JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"))), 2)
        yAdjust <- JR.idiv((JR.irem(JR.send(this, "jm_getHeight_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))), 2)
        xLeft <- xAdjust
        yUpper <- yAdjust
        xRight <- JR.i32(JR.send(this, "jm_getWidth_0") - xAdjust)
        yLower <- JR.i32(JR.send(this, "jm_getHeight_0") - yAdjust)
        JR.send(graphics, "jm_setColor_1", CanvasJPanel.jstatic_gridColor())
        {
            value <- yAdjust
            while (value <= JR.i32(JR.send(this, "jm_getHeight_0") - yAdjust)) {
            JR.send(graphics, "jm_drawLine_4", xLeft, value, xRight, value)
                value <- JR.i32(value + (JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0")))
            }
        }
        {
            value <- xAdjust
            while (value <= JR.i32(JR.send(this, "jm_getWidth_0") - xAdjust)) {
            JR.send(graphics, "jm_drawLine_4", value, yUpper, value, yLower)
                value <- JR.i32(value + (JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0")))
            }
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_drawGrid_1", CanvasJPanel.jvm_drawGrid_1)

CanvasJPanel.jvm_paint_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            if (JR.get(JR.send(this, "jm_getGrid_0"), "isChanged")) {
                JR.send(graphics, "jm_setColor_1", CanvasJPanel.jstatic_backgroundColor())
                JR.send(graphics, "jm_fillRect_4", 0, 0, JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getHeight_0"))
                if (JR.send(JR.send(this, "jm_getGrid_0"), "jm_getZoom_0") > 2 && JR.get(JR.send(this, "jm_getGrid_0"), "isGridOn") && JR.get(JR.send(this, "jm_getGrid_0"), "isGridPossible")) {
                    JR.send(this, "jm_setDefaultGrid_0")
                    JR.send(this, "jm_drawGrid_1", graphics)
                }
                JR.send(this, "jm_drawItems_1", graphics)
                JR.send(graphics, "jm_drawString_3", JR.toString(JR.send(this, "jm_getAngle_0")), JR.i32(JR.send(this, "jm_getWidth_0") - 75), JR.i32(JR.send(this, "jm_getHeight_0") - 15))
                JR.set(this$grid, "isChanged", FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_paint_1", CanvasJPanel.jvm_paint_1)

CanvasJPanel.jvm_repaint_0 <- function(this) {
        if (!is.null(this$grid)) {
            JR.set(this$grid, "isChanged", TRUE)
        }
        JR.sendSuper(CanvasJPanel.jclass, this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_repaint_0", CanvasJPanel.jvm_repaint_0)

CanvasJPanel.jvm_toDom_0 <- function(this) {
        return(JR.send(CanvasDom.jnew_1(this), "jm_toDom_0"))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_toDom_0", CanvasJPanel.jvm_toDom_0)

CanvasJPanel.jvm_changed_0 <- function(this) {
        JR.set(this$grid, "isChanged", TRUE)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_changed_0", CanvasJPanel.jvm_changed_0)

CanvasJPanel.jvm_mouseClicked_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.concat(JR.str(JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_CLICKED_LABEL")), JR.str(JR.send(this, "jm_logMouseEvent_1", mouseEvent))))
        if (!is.null(JR.send(this, "jm_getSelectedTool_0")) && JR.send(JR.send(this, "jm_getSelectedTool_0"), "jm_isActive_0")) {
            graphicItem <- JR.send(this, "jm_getSelectedTool_0")
            JR.send(graphicItem, "jm_mouseClicked_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
        } else {
            JR.send(this, "jm_setNewTool_0")
            graphicItem <- JR.send(this, "jm_getSelectedTool_0")
            if (!is.null(graphicItem)) {
                JR.send(graphicItem, "jm_mouseClicked_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
            }
        }
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
        JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
        JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
        JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseClicked_1", CanvasJPanel.jvm_mouseClicked_1)

CanvasJPanel.jvm_mouseEntered_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.send(this, "jm_logMouseEvent_1", mouseEvent))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseEntered_1", CanvasJPanel.jvm_mouseEntered_1)

CanvasJPanel.jvm_mouseExited_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.send(this, "jm_logMouseEvent_1", mouseEvent))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseExited_1", CanvasJPanel.jvm_mouseExited_1)

CanvasJPanel.jvm_mousePressed_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.concat(JR.str(JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_PRESSED_LABEL")), JR.str(JR.send(this, "jm_logMouseEvent_1", mouseEvent))))
        if (!is.null(JR.send(this, "jm_getSelectedTool_0"))) {
            graphicItem <- JR.send(this, "jm_getSelectedTool_0")
            JR.send(graphicItem, "jm_mousePressed_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
        }
        JR.send(this, "jm_requestFocus_0")
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mousePressed_1", CanvasJPanel.jvm_mousePressed_1)

CanvasJPanel.jvm_mouseReleased_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.concat(JR.str(JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_RELEASED_LABEL")), JR.str(JR.send(this, "jm_logMouseEvent_1", mouseEvent))))
        graphicItem <- JR.send(this, "jm_getSelectedTool_0")
        if (!is.null(graphicItem)) {
            JR.send(graphicItem, "jm_mouseReleased_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
        }
        JR.send(this, "jm_requestFocus_0")
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseReleased_1", CanvasJPanel.jvm_mouseReleased_1)

CanvasJPanel.jvm_mouseDragged_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.concat(JR.str(JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_DRAGGED_LABEL")), JR.str(JR.send(this, "jm_logMouseEvent_1", mouseEvent))))
        graphicItem <- JR.send(this, "jm_getSelectedTool_0")
        if (!is.null(graphicItem)) {
            JR.send(graphicItem, "jm_mouseDragged_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
        }
        JR.send(this, "jm_requestFocus_0")
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseDragged_1", CanvasJPanel.jvm_mouseDragged_1)

CanvasJPanel.jvm_mouseMoved_1 <- function(this, mouseEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatusNoLog_1", JR.concat(JR.str(JR.get(MouseStrings.jm_getInstance_0(), "MOUSE_MOVED_LABEL")), JR.str(JR.send(this, "jm_logMouseEvent_1", mouseEvent))))
        if (!is.null(JR.send(this, "jm_getSelectedTool_0")) && JR.send(JR.send(this, "jm_getSelectedTool_0"), "jm_isActive_0")) {
            graphicItem <- JR.send(this, "jm_getSelectedTool_0")
            JR.send(graphicItem, "jm_mouseMoved_3", mouseEvent, JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0"))
        }
        JR.send(this, "jm_requestFocus_0")
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_mouseMoved_1", CanvasJPanel.jvm_mouseMoved_1)

CanvasJPanel.jvm_logMouseEvent_1 <- function(this, mouseEvent) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(PositionStrings.jm_getInstance_0(), "X_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.idiv(JR.send(mouseEvent, "jm_getX_0"), JR.send(this, "jm_getXPixelsPerWorkAreaPixel_0")))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(PositionStrings.jm_getInstance_0(), "Y_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.idiv(JR.send(mouseEvent, "jm_getY_0"), JR.send(this, "jm_getYPixelsPerWorkAreaPixel_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CanvasJPanel.jclass, "jm_logMouseEvent_1", CanvasJPanel.jvm_logMouseEvent_1)

CanvasJPanel.jvm_keyPressed_1 <- function(this, keyEvent) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Key Pressed")
        jcaught1 <- tryCatch({
            graphicItemArray <- JR.send(JR.send(this$graphicItemHashMap, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(graphicItemArray)
            {
                index <- 0
                while (index < size) {
                graphicItemInterface <- JR.send(this$graphicItemHashMap, "jm_get_1", JR.aget(graphicItemArray, index))
                keyCode <- JR.send(keyEvent, "jm_getKeyCode_0")
                if (JR.send(graphicItemInterface, "jm_isActive_0")) {
                    if (JR.same(keyCode, JR.get(keyEvent, "VK_UP"))) {
                        JR.send(graphicItemInterface, "jm_translate_2", 0, JR.i32(-1))
                    } else if (JR.same(keyCode, JR.get(keyEvent, "VK_DOWN"))) {
                        JR.send(graphicItemInterface, "jm_translate_2", 0, 1)
                    } else if (JR.same(keyCode, JR.get(keyEvent, "VK_LEFT"))) {
                        JR.send(graphicItemInterface, "jm_translate_2", JR.i32(-1), 0)
                    } else if (JR.same(keyCode, JR.get(keyEvent, "VK_RIGHT"))) {
                        JR.send(graphicItemInterface, "jm_translate_2", 1, 0)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "KEY_PRESSED"), e)
            } else JR.throw(jcaught1)
        }
        if (!is.null(JR.send(this, "jm_getSelectedTool_0")) && JR.send(JR.send(this, "jm_getSelectedTool_0"), "jm_isActive_0")) {
            JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Key Pressed for Tool")
            graphicItem <- JR.send(this, "jm_getSelectedTool_0")
            JR.send(graphicItem, "jm_keyPressed_1", keyEvent)
        } else {
            JR.send(this, "jm_setNewTool_0")
        }
        JR.set(this$grid, "isChanged", TRUE)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_keyPressed_1", CanvasJPanel.jvm_keyPressed_1)

CanvasJPanel.jvm_keyReleased_1 <- function(this, keyEvent) {
}
JR.defineMethod(CanvasJPanel.jclass, "jm_keyReleased_1", CanvasJPanel.jvm_keyReleased_1)

CanvasJPanel.jvm_keyTyped_1 <- function(this, keyEvent) {
}
JR.defineMethod(CanvasJPanel.jclass, "jm_keyTyped_1", CanvasJPanel.jvm_keyTyped_1)

CanvasJPanel.jvm_delete_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_remove_1", JR.send(evt, "jm_getTreeNode_0"))
        JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
        JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
        JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
}
JR.defineMethod(CanvasJPanel.jclass, "jm_delete_1", CanvasJPanel.jvm_delete_1)

CanvasJPanel.jvm_deselect_1 <- function(this, evt) {
        graphicItemInterface <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", JR.send(evt, "jm_getTreeNode_0"))
        if (!is.null(graphicItemInterface)) {
            JR.send(graphicItemInterface, "jm_setColor_1", Color.jstatic_WHITE())
            JR.send(graphicItemInterface, "jm_deactivate_0")
            JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_deselect_1", CanvasJPanel.jvm_deselect_1)

CanvasJPanel.jvm_highlight_1 <- function(this, evt) {
        graphicItemInterface <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", JR.send(evt, "jm_getTreeNode_0"))
        if (!is.null(graphicItemInterface)) {
            JR.send(graphicItemInterface, "jm_setColor_1", Color.jstatic_YELLOW())
            JR.send(graphicItemInterface, "jm_activate_0")
            JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_highlight_1", CanvasJPanel.jvm_highlight_1)

CanvasJPanel.jvm_duplicate_0 <- function(this) {
        newCanvasJPanel <- CanvasJPanel.jnew_4(this$workAreaJTreeJPanel, JR.send(this, "jm_getSize_0"), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getWidth_0"), JR.send(JR.send(this, "jm_getCanvasDimension_0"), "jm_getHeight_0"))
        JR.send(newCanvasJPanel, "jm_setGrid_1", JR.send(JR.send(this, "jm_getGrid_0"), "jm_getGrid_0"))
        JR.send(newCanvasJPanel, "jm_setAngle_1", JR.send(this, "jm_getAngle_0"))
        JR.send(newCanvasJPanel, "jm_duplicateGraphicItemHashMap_1", JR.send(this, "jm_getGraphicItemHashMap_0"))
        JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
        JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
        JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
        return(newCanvasJPanel)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_duplicate_0", CanvasJPanel.jvm_duplicate_0)

CanvasJPanel.jvm_duplicate_1 <- function(this, event) {
        treeNode <- JR.send(event, "jm_getTreeNode_0")
        graphicItem <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", treeNode)
        if (!is.null(graphicItem)) {
            JR.send(this, "jm_duplicateGraphicItem_1", graphicItem)
            JR.send(this$workAreaJTreeJPanel, "jm_updateTree_0")
            JR.send(this$workAreaJTreeJPanel, "jm_expand_0")
            JR.send(this$workAreaJTreeJPanel, "jm_repaint_0")
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_duplicate_1", CanvasJPanel.jvm_duplicate_1)

CanvasJPanel.jvm_rotate_1 <- function(this, event) {
        treeNode <- JR.send(event, "jm_getTreeNode_0")
        graphicItem <- JR.send(JR.send(this, "jm_getGraphicItemHashMap_0"), "jm_get_1", treeNode)
        if (!is.null(graphicItem)) {
            JR.send(graphicItem, "jm_addAngle_1", JR.send(event, "jm_getAngle_0"))
        }
}
JR.defineMethod(CanvasJPanel.jclass, "jm_rotate_1", CanvasJPanel.jvm_rotate_1)

CanvasJPanel.jvm_getCanvasDimension_0 <- function(this) {
        return(this$canvasDimension)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getCanvasDimension_0", CanvasJPanel.jvm_getCanvasDimension_0)

CanvasJPanel.jvm_setCanvasDimension_1 <- function(this, canvasDimension) {
        this$canvasDimension <- canvasDimension
}
JR.defineMethod(CanvasJPanel.jclass, "jm_setCanvasDimension_1", CanvasJPanel.jvm_setCanvasDimension_1)

CanvasJPanel.jvm_getGrid_0 <- function(this) {
        return(this$grid)
}
JR.defineMethod(CanvasJPanel.jclass, "jm_getGrid_0", CanvasJPanel.jvm_getGrid_0)



