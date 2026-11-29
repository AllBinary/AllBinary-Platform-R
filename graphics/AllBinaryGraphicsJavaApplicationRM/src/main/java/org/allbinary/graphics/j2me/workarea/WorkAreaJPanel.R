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
# package org.allbinary.graphics.j2me.workarea

WorkAreaJPanel.jclass <- JR.newClass("WorkAreaJPanel", function() JPanel.jclass, function() list(WorkAreaJPanelInterface.jclass, MyCanvasEventListener.jclass, EventListener.jclass, Runnable.jclass),
    list(logUtil = NULL, canvasJPanelList = NULL, canvasHolderJPanel = NULL, name = NULL, selectedFrame = 0, propertiesJPanel = NULL, workAreaJTreeJPanel = NULL, isPlaying = FALSE, innerJPanel = NULL), FALSE)
WorkAreaJPanel.jcell_document <- NULL
WorkAreaJPanel.jclinitDone <- FALSE
WorkAreaJPanel.jclinit <- function() {
    if (!WorkAreaJPanel.jclinitDone) {
        WorkAreaJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
WorkAreaJPanel.jstatic_document <- function() { WorkAreaJPanel.jclinit(); WorkAreaJPanel.jcell_document }
WorkAreaJPanel.jsetstatic_document <- function(jvalue) { WorkAreaJPanel.jclinit(); WorkAreaJPanel.jcell_document <<- jvalue; invisible(jvalue) }

WorkAreaJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$isPlaying <- FALSE
    invisible(NULL)
    invisible(NULL)
}

WorkAreaJPanel.jinit_4 <- function(this, name, dimension, x, y) {
    JPanel.jinit_0(this)
    WorkAreaJPanel.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_initComponents_0")
            this$name <- name
            JR.send(this, "jm_initMyComponents_1", dimension)
            this$workAreaJTreeJPanel <- WorkAreaJTreeJPanel.jnew_1(this$name)
            canvasJPanel <- CanvasJPanel.jnew_4(this$workAreaJTreeJPanel, JR.send(this, "jm_getSize_0"), x, y)
            JR.send(this$canvasJPanelList, "jm_add_1", canvasJPanel)
            this$selectedFrame <- 0
            JR.send(this$propertiesJPanel, "jm_set_1", this$workAreaJTreeJPanel)
            JR.send(this$canvasHolderJPanel, "jm_add_1", canvasJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
WorkAreaJPanel.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(WorkAreaJPanel.jclass); WorkAreaJPanel.jinit_4(this, jp1, jp2, jp3, jp4); this }

WorkAreaJPanel.jinit_2 <- function(this, workAreaDom, dimension) {
    JPanel.jinit_0(this)
    WorkAreaJPanel.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_initComponents_0")
            this$name <- JR.send(workAreaDom, "jm_getName_0")
            JR.send(this, "jm_initMyComponents_1", dimension)
            canvasNodeList <- JR.send(workAreaDom, "jm_getCanvasNodes_0")
            numberOfFrames <- JR.send(canvasNodeList, "jm_size_0")
            {
                index <- 0
                while (index < numberOfFrames) {
                node <- JR.send(canvasNodeList, "jm_get_1", index)
                canvasJPanel <- CanvasJPanel.jnew_3(this$workAreaJTreeJPanel, JR.send(this, "jm_getSize_0"), CanvasDom.jnew_1(node))
                JR.send(this$canvasJPanelList, "jm_add_1", canvasJPanel)
                    index <- JR.i32(index + 1)
                }
            }
            this$selectedFrame <- 0
            JR.send(this$canvasHolderJPanel, "jm_add_1", JR.send(this, "jm_getCurrentFrame_0"))
            JR.send(this$propertiesJPanel, "jm_set_1", this$workAreaJTreeJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_LOADINGERROR())) {
                JR.send(this$logUtil, "jm_put_4", "Constructor Error", this, "WorkAreaJPanel", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
WorkAreaJPanel.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(WorkAreaJPanel.jclass); WorkAreaJPanel.jinit_2(this, jp1, jp2); this }

WorkAreaJPanel.jvm_initMyComponents_1 <- function(this, dimension) {
        this$workAreaJTreeJPanel <- WorkAreaJTreeJPanel.jnew_1(this$name)
        this$canvasHolderJPanel <- JPanel.jnew_0()
        JR.send(this$canvasHolderJPanel, "jm_setSize_1", dimension)
        JR.send(this$canvasHolderJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this, "jm_setSize_1", dimension)
        this$canvasJPanelList <- LinkedList.jnew_0()
        gridBagLayout <- GridBagLayout.jnew_0()
        gridBagConstraints <- GridBagConstraints.jnew_0()
        JR.send(this$innerJPanel, "jm_setLayout_1", gridBagLayout)
        JR.set(gridBagConstraints, "gridx", 0)
        JR.set(gridBagConstraints, "gridy", 0)
        JR.set(gridBagConstraints, "gridwidth", 1)
        JR.set(gridBagConstraints, "fill", GridBagConstraints.jstatic_BOTH())
        JR.set(gridBagConstraints, "weightx", .05)
        JR.set(gridBagConstraints, "weighty", .05)
        toolJPanel <- ToolJPanel.jnew_0()
        JR.send(gridBagLayout, "jm_setConstraints_2", toolJPanel, gridBagConstraints)
        JR.send(this$innerJPanel, "jm_add_1", toolJPanel)
        gridBagConstraints <- GridBagConstraints.jnew_0()
        JR.set(gridBagConstraints, "gridx", 1)
        JR.set(gridBagConstraints, "gridy", 0)
        JR.set(gridBagConstraints, "gridwidth", 6)
        JR.set(gridBagConstraints, "fill", GridBagConstraints.jstatic_BOTH())
        JR.set(gridBagConstraints, "weightx", 1)
        JR.set(gridBagConstraints, "weighty", 1)
        JR.send(gridBagLayout, "jm_setConstraints_2", this$canvasHolderJPanel, gridBagConstraints)
        JR.send(this$innerJPanel, "jm_add_1", this$canvasHolderJPanel)
        gridBagConstraints <- GridBagConstraints.jnew_0()
        JR.set(gridBagConstraints, "gridx", 8)
        JR.set(gridBagConstraints, "gridy", 0)
        JR.set(gridBagConstraints, "gridwidth", GridBagConstraints.jstatic_REMAINDER())
        JR.set(gridBagConstraints, "fill", GridBagConstraints.jstatic_BOTH())
        JR.set(gridBagConstraints, "weightx", .1)
        JR.set(gridBagConstraints, "weighty", .1)
        this$propertiesJPanel <- PropertiesJPanel.jnew_0()
        JR.send(gridBagLayout, "jm_setConstraints_2", this$propertiesJPanel, gridBagConstraints)
        JR.send(this$innerJPanel, "jm_add_1", this$propertiesJPanel)
        MyCanvasEventService.jm_addListener_1(this)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_initMyComponents_1", WorkAreaJPanel.jvm_initMyComponents_1)

WorkAreaJPanel.jvm_getCanvasHashMap_0 <- function(this) {
        canvasJPanelHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        size <- JR.send(this$canvasJPanelList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            canvasJPanel <- JR.send(this$canvasJPanelList, "jm_get_1", index)
            JR.send(canvasJPanelHashMap, "jm_put_2", JR.send(canvasJPanel, "jm_getTreeNode_0"), index)
                index <- JR.i32(index + 1)
            }
        }
        return(canvasJPanelHashMap)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_getCanvasHashMap_0", WorkAreaJPanel.jvm_getCanvasHashMap_0)

WorkAreaJPanel.jvm_play_0 <- function(this) {
        this$isPlaying <- TRUE
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_play_0", WorkAreaJPanel.jvm_play_0)

WorkAreaJPanel.jvm_stop_0 <- function(this) {
        this$isPlaying <- FALSE
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_stop_0", WorkAreaJPanel.jvm_stop_0)

WorkAreaJPanel.jvm_isPlaying_0 <- function(this) {
        return(this$isPlaying)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_isPlaying_0", WorkAreaJPanel.jvm_isPlaying_0)

WorkAreaJPanel.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_getName_0", WorkAreaJPanel.jvm_getName_0)

WorkAreaJPanel.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_setName_1", WorkAreaJPanel.jvm_setName_1)

WorkAreaJPanel.jvm_disableCanvas_0 <- function(this) {
        JR.send(this$canvasHolderJPanel, "jm_removeAll_0")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_disableCanvas_0", WorkAreaJPanel.jvm_disableCanvas_0)

WorkAreaJPanel.jvm_enableCanvas_0 <- function(this) {
        JR.send(this$canvasHolderJPanel, "jm_add_1", JR.send(this, "jm_getCurrentFrame_0"))
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_enableCanvas_0", WorkAreaJPanel.jvm_enableCanvas_0)

WorkAreaJPanel.jvm_deselect_0 <- function(this) {
        JR.sendSuper(WorkAreaJPanel.jclass, this, "jm_setVisible_1", FALSE)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_deselect_0", WorkAreaJPanel.jvm_deselect_0)

WorkAreaJPanel.jvm_select_0 <- function(this) {
        JR.sendSuper(WorkAreaJPanel.jclass, this, "jm_setVisible_1", TRUE)
        if (JR.same(JR.send(this$canvasHolderJPanel, "jm_getComponentCount_0"), 1)) {
            component <- JR.send(this$canvasHolderJPanel, "jm_getComponent_1", 0)
            if (!is.null(component)) {
                JR.send(component, "jm_repaint_0")
            }
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_select_0", WorkAreaJPanel.jvm_select_0)

WorkAreaJPanel.jvm_changeZoom_1 <- function(this, factor) {
        size <- JR.send(this$canvasJPanelList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            canvasJPanel <- JR.send(this$canvasJPanelList, "jm_get_1", index)
            JR.send(JR.send(canvasJPanel, "jm_getGrid_0"), "jm_setZoom_1", JR.i32(JR.send(JR.send(canvasJPanel, "jm_getGrid_0"), "jm_getZoom_0") + factor))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_changeZoom_1", WorkAreaJPanel.jvm_changeZoom_1)

WorkAreaJPanel.jvm_getCurrentFrame_0 <- function(this) {
        return(JR.send(this$canvasJPanelList, "jm_get_1", this$selectedFrame))
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_getCurrentFrame_0", WorkAreaJPanel.jvm_getCurrentFrame_0)

WorkAreaJPanel.jvm_initDuplicate_1 <- function(this, newCanvasJPanel) {
        if (!is.null(newCanvasJPanel)) {
            JR.send(this$canvasJPanelList, "jm_add_1", newCanvasJPanel)
            JR.send(this, "jm_select_1", JR.i32(JR.send(this$canvasJPanelList, "jm_size_0") - 1))
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_initDuplicate_1", WorkAreaJPanel.jvm_initDuplicate_1)

WorkAreaJPanel.jvm_duplicate_1 <- function(this, jp1) {
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_duplicate_1", WorkAreaJPanel.jvm_duplicate_1)

WorkAreaJPanel.jvm_autoRotate_2 <- function(this, increments, totalAngle) {
        incrementAngle <- (JR.idiv(totalAngle, increments))
        {
            index <- 1
            while (index < increments) {
            canvasJPanel <- JR.send(this, "jm_getCurrentFrame_0")
            newCanvasJPanel <- JR.send(canvasJPanel, "jm_duplicate_0")
            JR.send(newCanvasJPanel, "jm_setAngle_1", JR.imul(incrementAngle, index))
            JR.send(this, "jm_initDuplicate_1", newCanvasJPanel)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_autoRotate_2", WorkAreaJPanel.jvm_autoRotate_2)

WorkAreaJPanel.jvm_explodeAll_0 <- function(this) {
        canvasJPanel <- JR.send(this, "jm_getCurrentFrame_0")
        JR.send(canvasJPanel, "jm_explodeAll_0")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_explodeAll_0", WorkAreaJPanel.jvm_explodeAll_0)

WorkAreaJPanel.jvm_autoExplode_2 <- function(this, numberOfFrames, explodeType) {
        {
            index <- 1
            while (index < numberOfFrames) {
            canvasJPanel <- JR.send(this, "jm_getCurrentFrame_0")
            newCanvasJPanel <- JR.send(canvasJPanel, "jm_duplicate_0")
            JR.send(newCanvasJPanel, "jm_explode_2", JR.i32(index + 1), explodeType)
            JR.send(this, "jm_initDuplicate_1", newCanvasJPanel)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_autoExplode_2", WorkAreaJPanel.jvm_autoExplode_2)

WorkAreaJPanel.jvm_autoMirror_0 <- function(this) {
        canvasJPanel <- JR.send(this, "jm_getCurrentFrame_0")
        newCanvasJPanel <- JR.send(canvasJPanel, "jm_duplicate_0")
        JR.send(newCanvasJPanel, "jm_mirror_0")
        JR.send(this, "jm_initDuplicate_1", newCanvasJPanel)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_autoMirror_0", WorkAreaJPanel.jvm_autoMirror_0)

WorkAreaJPanel.jvm_select_1 <- function(this, jp1) {
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_select_1", WorkAreaJPanel.jvm_select_1)

WorkAreaJPanel.jm_getDocument_0 <- function() {
        return(WorkAreaJPanel.jstatic_document())
}

WorkAreaJPanel.jvm_toDocument_0 <- function(this) {
        WorkAreaJPanel.jsetstatic_document(JR.send(DomHelper.jm_getInstance_0(), "jm_createDocument_0"))
        workAreaNode <- JR.send(WorkAreaJPanel.jstatic_document(), "jm_createElement_1", WorkAreaDom.jstatic_WORKAREA())
        nameNode <- JR.send(WorkAreaJPanel.jstatic_document(), "jm_createElement_1", WorkAreaDom.jstatic_NAME())
        nameTextNode <- JR.send(WorkAreaJPanel.jstatic_document(), "jm_createTextNode_1", this$name)
        JR.send(nameNode, "jm_appendChild_1", nameTextNode)
        framesNode <- JR.send(WorkAreaJPanel.jstatic_document(), "jm_createElement_1", WorkAreaDom.jstatic_FRAMES())
        size <- JR.send(this$canvasJPanelList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            canvasJPanel <- JR.send(this$canvasJPanelList, "jm_get_1", index)
            JR.send(framesNode, "jm_appendChild_1", JR.send(canvasJPanel, "jm_toDom_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(workAreaNode, "jm_appendChild_1", nameNode)
        JR.send(workAreaNode, "jm_appendChild_1", framesNode)
        JR.send(WorkAreaJPanel.jstatic_document(), "jm_appendChild_1", workAreaNode)
        return(WorkAreaJPanel.jstatic_document())
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_toDocument_0", WorkAreaJPanel.jvm_toDocument_0)

WorkAreaJPanel.jvm_initComponents_0 <- function(this) {
        this$innerJPanel <- JPanel.jnew_0()
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this$innerJPanel, "jm_addKeyListener_1", local({
            jaclass <- JR.newClass("WorkAreaJPanel$Anonymous", function() KeyAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_keyTyped_1", function(this, evt) {
                JR.send(this, "jm_innerJPanelKeyTyped_1", evt)
})
            JR.defineMethod(jaclass, "jm_keyPressed_1", function(this, evt) {
                JR.send(this, "jm_innerJPanelKeyPressed_1", evt)
})
            JR.defineMethod(jaclass, "jm_keyReleased_1", function(this, evt) {
                JR.send(this, "jm_innerJPanelKeyReleased_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            KeyAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$innerJPanel)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_initComponents_0", WorkAreaJPanel.jvm_initComponents_0)

WorkAreaJPanel.jvm_innerJPanelKeyReleased_1 <- function(this, evt) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Key Pressed1")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_innerJPanelKeyReleased_1", WorkAreaJPanel.jvm_innerJPanelKeyReleased_1)

WorkAreaJPanel.jvm_innerJPanelKeyPressed_1 <- function(this, evt) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Key Pressed2")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_innerJPanelKeyPressed_1", WorkAreaJPanel.jvm_innerJPanelKeyPressed_1)

WorkAreaJPanel.jvm_innerJPanelKeyTyped_1 <- function(this, evt) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Key Pressed3")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_innerJPanelKeyTyped_1", WorkAreaJPanel.jvm_innerJPanelKeyTyped_1)

WorkAreaJPanel.jvm_keyPressed_1 <- function(this, keyEvent) {
        JR.send(JR.send(this, "jm_getCurrentFrame_0"), "jm_keyPressed_1", keyEvent)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_keyPressed_1", WorkAreaJPanel.jvm_keyPressed_1)

WorkAreaJPanel.jvm_keyReleased_1 <- function(this, keyEvent) {
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_keyReleased_1", WorkAreaJPanel.jvm_keyReleased_1)

WorkAreaJPanel.jvm_keyTyped_1 <- function(this, keyEvent) {
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_keyTyped_1", WorkAreaJPanel.jvm_keyTyped_1)

WorkAreaJPanel.jvm_delete_1 <- function(this, evt) {
        canvasJPanelHashMap <- JR.send(this, "jm_getCanvasHashMap_0")
        if (JR.send(canvasJPanelHashMap, "jm_containsKey_1", JR.send(evt, "jm_getTreeNode_0"))) {
            JR.send(this$canvasHolderJPanel, "jm_removeAll_0")
            frameInt <- JR.send(canvasJPanelHashMap, "jm_get_1", JR.send(evt, "jm_getTreeNode_0"))
            JR.send(this$canvasJPanelList, "jm_remove_1", JR.send(frameInt, "jm_intValue_0"))
            JR.send(this, "jm_select_1", JR.send(frameInt, "jm_intValue_0"))
        }
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_delete_1", WorkAreaJPanel.jvm_delete_1)

WorkAreaJPanel.jvm_rotate_1 <- function(this, evt) {
        canvasJPanelHashMap <- JR.send(this, "jm_getCanvasHashMap_0")
        treeNode <- JR.send(evt, "jm_getTreeNode_0")
        frameInt <- JR.send(canvasJPanelHashMap, "jm_get_1", JR.send(evt, "jm_getTreeNode_0"))
        canvasJPanel <- JR.send(this$canvasJPanelList, "jm_get_1", JR.send(frameInt, "jm_intValue_0"))
        if (!is.null(canvasJPanel)) {
            JR.send(canvasJPanel, "jm_addAngle_1", JR.send(evt, "jm_getAngle_0"))
            JR.send(this, "jm_select_1", JR.send(frameInt, "jm_intValue_0"))
        }
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", "Canvas Rotated")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_rotate_1", WorkAreaJPanel.jvm_rotate_1)

WorkAreaJPanel.jvm_explode_1 <- function(this, evt) {
        JR.send(this, "jm_explodeAll_0")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_explode_1", WorkAreaJPanel.jvm_explode_1)

WorkAreaJPanel.jvm_autoExplode_1 <- function(this, evt) {
        JR.send(this, "jm_autoExplode_2", 10, 0)
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_autoExplode_1", WorkAreaJPanel.jvm_autoExplode_1)

WorkAreaJPanel.jvm_center_0 <- function(this) {
        canvasJPanel <- JR.send(this, "jm_getCurrentFrame_0")
        JR.send(canvasJPanel, "jm_center_0")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_center_0", WorkAreaJPanel.jvm_center_0)

WorkAreaJPanel.jvm_center_1 <- function(this, evt) {
        JR.send(this, "jm_center_0")
}
JR.defineMethod(WorkAreaJPanel.jclass, "jm_center_1", WorkAreaJPanel.jvm_center_1)

WorkAreaJPanel.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            while (TRUE) {
                if (JR.send(this, "jm_isPlaying_0")) {
                    size <- JR.send(this$canvasJPanelList, "jm_size_0")
                    {
                        index <- 0
                        while (index < size) {
                        if (!JR.send(this, "jm_isPlaying_0")) {
                            break
                        }
                        JR.send(this, "jm_select_1", index)
                        Thread.jm_sleep_1(100)
                            index <- JR.i32(index + 1)
                        }
                    }
                } else {
                    Thread.jm_sleep_1(500)
                }
                Thread.jm_sleep_1(250)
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
JR.defineMethod(WorkAreaJPanel.jclass, "jm_run_0", WorkAreaJPanel.jvm_run_0)



