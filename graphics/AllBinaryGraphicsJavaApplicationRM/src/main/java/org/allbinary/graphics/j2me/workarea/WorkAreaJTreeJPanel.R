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

WorkAreaJTreeJPanel.jclass <- JR.newClass("WorkAreaJTreeJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, rootTreeNode = NULL, workAreaJTree = NULL, highlightedBasicArrayList = NULL, copyJMenuItem = NULL, deleteJMenuItem = NULL, itemJPopupMenu = NULL, itemJScrollPane1 = NULL, rotateJMenuItem = NULL, workAreaPropertiesJPanel = NULL), FALSE)
WorkAreaJTreeJPanel.jclinitDone <- FALSE
WorkAreaJTreeJPanel.jclinit <- function() {
    if (!WorkAreaJTreeJPanel.jclinitDone) {
        WorkAreaJTreeJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkAreaJTreeJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

WorkAreaJTreeJPanel.jinit_1 <- function(this, workAreaName) {
    JPanel.jinit_0(this)
    WorkAreaJTreeJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$rootTreeNode <- DefaultMutableTreeNode.jnew_1(workAreaName)
        JR.send(this$workAreaPropertiesJPanel, "jm_removeAll_0")
        JR.send(this, "jm_updateTree_0")
        this$highlightedBasicArrayList <- BasicArrayListD.jnew_0()
    invisible(this)
}
WorkAreaJTreeJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(WorkAreaJTreeJPanel.jclass); WorkAreaJTreeJPanel.jinit_1(this, jp1); this }

WorkAreaJTreeJPanel.jvm_add_1 <- function(this, treeNode) {
        JR.send(this$rootTreeNode, "jm_add_1", treeNode)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_add_1", WorkAreaJTreeJPanel.jvm_add_1)

WorkAreaJTreeJPanel.jvm_updateTree_0 <- function(this) {
        this$workAreaJTree <- JTree.jnew_1(this$rootTreeNode)
        JR.send(this$workAreaJTree, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_workAreaJTreeMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$workAreaPropertiesJPanel, "jm_removeAll_0")
        JR.send(this$workAreaPropertiesJPanel, "jm_add_1", this$workAreaJTree)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_updateTree_0", WorkAreaJTreeJPanel.jvm_updateTree_0)

WorkAreaJTreeJPanel.jvm_getNode_1 <- function(this, jp1) {
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_getNode_1", WorkAreaJTreeJPanel.jvm_getNode_1)

WorkAreaJTreeJPanel.jvm_deselectAll_0 <- function(this) {
        size <- JR.send(this$highlightedBasicArrayList, "jm_size_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("size: ", JR.str(size)), this, "deselectAll")
        {
            index <- 0
            while (index < size) {
            node <- JR.send(this$highlightedBasicArrayList, "jm_get_1", index)
            MyGraphicItemEventService.jm_fire_1(MyGraphicItemEvent.jnew_1(MyGraphicItemEventSource.jnew_2(MyGraphicItemEventService.jstatic_DESELECT(), node)))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$highlightedBasicArrayList, "jm_clear_0")
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_deselectAll_0", WorkAreaJTreeJPanel.jvm_deselectAll_0)

WorkAreaJTreeJPanel.jvm_selectGraphicItem_1 <- function(this, node) {
        JR.send(this$highlightedBasicArrayList, "jm_add_1", node)
        MyGraphicItemEventService.jm_fire_1(MyGraphicItemEvent.jnew_1(MyGraphicItemEventSource.jnew_2(MyGraphicItemEventService.jstatic_SELECT(), node)))
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_selectGraphicItem_1", WorkAreaJTreeJPanel.jvm_selectGraphicItem_1)

WorkAreaJTreeJPanel.jvm_removeGraphicItem_1 <- function(this, node) {
        MyGraphicItemEventService.jm_fire_1(MyGraphicItemEvent.jnew_1(MyGraphicItemEventSource.jnew_2(MyGraphicItemEventService.jstatic_DELETE(), node)))
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_removeGraphicItem_1", WorkAreaJTreeJPanel.jvm_removeGraphicItem_1)

WorkAreaJTreeJPanel.jvm_removeCanvas_1 <- function(this, node) {
        MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_DELETE(), node)))
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_removeCanvas_1", WorkAreaJTreeJPanel.jvm_removeCanvas_1)

WorkAreaJTreeJPanel.jvm_remove_1 <- function(this, treePath) {
        node <- JR.send(this, "jm_getNode_1", treePath)
        if (!is.null(node)) {
            if (JR.instanceOf(JR.send(node, "jm_getUserObject_0"), CanvasTreeLabel.jclass)) {
                JR.send(this, "jm_removeCanvas_1", node)
            } else {
                JR.send(this, "jm_removeGraphicItem_1", node)
            }
        }
        parent <- JR.send(node, "jm_getParent_0")
        JR.send(parent, "jm_remove_1", node)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_remove_1", WorkAreaJTreeJPanel.jvm_remove_1)

WorkAreaJTreeJPanel.jvm_copy_0 <- function(this) {
        treePath <- JR.send(this$workAreaJTree, "jm_getSelectionPath_0")
        JR.send(this, "jm_copy_1", treePath)
        JR.send(this, "jm_updateTree_0")
        JR.send(this, "jm_expand_0")
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_copy_0", WorkAreaJTreeJPanel.jvm_copy_0)

WorkAreaJTreeJPanel.jvm_copy_1 <- function(this, treePath) {
        node <- JR.send(this, "jm_getNode_1", treePath)
        if (!is.null(node)) {
            if (JR.instanceOf(JR.send(node, "jm_getUserObject_0"), CanvasTreeLabel.jclass)) {
                MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_DUPLICATE(), node)))
            } else {
                MyGraphicItemEventService.jm_fire_1(MyGraphicItemEvent.jnew_1(MyGraphicItemEventSource.jnew_2(MyGraphicItemEventService.jstatic_DUPLICATE(), node)))
            }
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_copy_1", WorkAreaJTreeJPanel.jvm_copy_1)

WorkAreaJTreeJPanel.jvm_rotate_2 <- function(this, treePath, angle) {
        node <- JR.send(this, "jm_getNode_1", treePath)
        if (!is.null(node)) {
            if (JR.instanceOf(JR.send(node, "jm_getUserObject_0"), CanvasTreeLabel.jclass)) {
                MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_3(MyCanvasEventService.jstatic_ROTATE(), angle, node)))
            } else {
                MyGraphicItemEventService.jm_fire_1(MyGraphicItemEvent.jnew_1(MyGraphicItemEventSource.jnew_3(MyGraphicItemEventService.jstatic_ROTATE(), angle, node)))
            }
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_rotate_2", WorkAreaJTreeJPanel.jvm_rotate_2)

WorkAreaJTreeJPanel.jvm_getRootTreeNode_0 <- function(this) {
        return(this$rootTreeNode)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_getRootTreeNode_0", WorkAreaJTreeJPanel.jvm_getRootTreeNode_0)

WorkAreaJTreeJPanel.jvm_expand_0 <- function(this) {
        JR.send(this$workAreaJTree, "jm_expandRow_1", 0)
        JR.send(this$workAreaJTree, "jm_expandRow_1", 1)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_expand_0", WorkAreaJTreeJPanel.jvm_expand_0)

WorkAreaJTreeJPanel.jvm_expand_1 <- function(this, treePath) {
        JR.send(this$workAreaJTree, "jm_expandPath_1", treePath)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_expand_1", WorkAreaJTreeJPanel.jvm_expand_1)

WorkAreaJTreeJPanel.jvm_initComponents_0 <- function(this) {
        this$itemJPopupMenu <- JPopupMenu.jnew_0()
        this$deleteJMenuItem <- JMenuItem.jnew_0()
        this$copyJMenuItem <- JMenuItem.jnew_0()
        this$rotateJMenuItem <- JMenuItem.jnew_0()
        this$itemJScrollPane1 <- JScrollPane.jnew_0()
        this$workAreaPropertiesJPanel <- JPanel.jnew_0()
        JR.send(this$itemJPopupMenu, "jm_addPopupMenuListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() PopupMenuListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_popupMenuCanceled_1", function(this, evt) {
})
            JR.defineMethod(jaclass, "jm_popupMenuWillBecomeInvisible_1", function(this, evt) {
                JR.send(this, "jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1", evt)
})
            JR.defineMethod(jaclass, "jm_popupMenuWillBecomeVisible_1", function(this, evt) {
                JR.send(this, "jm_itemJPopupMenuPopupMenuWillBecomeVisible_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            PopupMenuListener.jinit_0(jself)
            jself
        }))
        JR.send(this$deleteJMenuItem, "jm_setText_1", "Delete")
        JR.send(this$deleteJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_deleteJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$itemJPopupMenu, "jm_add_1", this$deleteJMenuItem)
        JR.send(this$copyJMenuItem, "jm_setText_1", "Copy")
        JR.send(this$copyJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_copyJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$itemJPopupMenu, "jm_add_1", this$copyJMenuItem)
        JR.send(this$rotateJMenuItem, "jm_setText_1", "Rotate 45*")
        JR.send(this$rotateJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_rotateJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$itemJPopupMenu, "jm_add_1", this$rotateJMenuItem)
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this$workAreaPropertiesJPanel, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("WorkAreaJTreeJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_workAreaPropertiesJPanelMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$workAreaPropertiesJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$itemJScrollPane1, "jm_setViewportView_1", this$workAreaPropertiesJPanel)
        JR.send(this, "jm_add_1", this$itemJScrollPane1)
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_initComponents_0", WorkAreaJTreeJPanel.jvm_initComponents_0)

WorkAreaJTreeJPanel.jvm_rotateJMenuItemMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            treePath <- JR.send(this$workAreaJTree, "jm_getSelectionPath_0")
            JR.send(this, "jm_rotate_2", treePath, 45)
            JR.send(this, "jm_updateTree_0")
            JR.send(this, "jm_expand_0")
            JR.send(this, "jm_repaint_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "rotateJMenuItemMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_rotateJMenuItemMousePressed_1", WorkAreaJTreeJPanel.jvm_rotateJMenuItemMousePressed_1)

WorkAreaJTreeJPanel.jvm_workAreaJTreeMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            selectedTreePathArray <- JR.send(this$workAreaJTree, "jm_getSelectionPaths_0")
            list <- JR.send(this, "jm_getNode_1", selectedTreePathArray)
            if (JR.send(list, "jm_size_0") > 0) {
                if (JR.same((JR.band(JR.send(evt, "jm_getModifiers_0"), JR.get(evt, "BUTTON3_MASK"))), JR.get(evt, "BUTTON3_MASK"))) {
                    {
                        index <- 0
                        while (index < JR.alength(selectedTreePathArray)) {
                        defaultMutableTreeNode <- JR.send(list, "jm_get_1", index)
                        if (JR.instanceOf(JR.send(defaultMutableTreeNode, "jm_getUserObject_0"), CanvasTreeLabel.jclass)) {
                            JR.send(this$itemJPopupMenu, "jm_show_3", this, JR.send(evt, "jm_getX_0"), JR.send(evt, "jm_getY_0"))
                        } else {
                            JR.send(this$itemJPopupMenu, "jm_show_3", this, JR.send(evt, "jm_getX_0"), JR.send(evt, "jm_getY_0"))
                        }
                            index <- JR.i32(index + 1)
                        }
                    }
                }
                if (JR.same((JR.band(JR.send(evt, "jm_getModifiers_0"), JR.get(evt, "BUTTON1_MASK"))), JR.get(evt, "BUTTON1_MASK"))) {
                    JR.send(this, "jm_deselectAll_0")
                    {
                        index <- 0
                        while (index < JR.alength(selectedTreePathArray)) {
                        defaultMutableTreeNode <- JR.send(list, "jm_get_1", index)
                        if (JR.instanceOf(JR.send(defaultMutableTreeNode, "jm_getUserObject_0"), CanvasTreeLabel.jclass)) {
                            MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_SELECT(), defaultMutableTreeNode)))
                        } else {
                            JR.send(this, "jm_selectGraphicItem_1", defaultMutableTreeNode)
                        }
                            index <- JR.i32(index + 1)
                        }
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "workAreaJTreeMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_workAreaJTreeMousePressed_1", WorkAreaJTreeJPanel.jvm_workAreaJTreeMousePressed_1)

WorkAreaJTreeJPanel.jvm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 <- function(this, evt) {
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1", WorkAreaJTreeJPanel.jvm_itemJPopupMenuPopupMenuWillBecomeInvisible_1)

WorkAreaJTreeJPanel.jvm_itemJPopupMenuPopupMenuWillBecomeVisible_1 <- function(this, evt) {
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_itemJPopupMenuPopupMenuWillBecomeVisible_1", WorkAreaJTreeJPanel.jvm_itemJPopupMenuPopupMenuWillBecomeVisible_1)

WorkAreaJTreeJPanel.jvm_copyJMenuItemMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_copy_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "copyJMenuItemMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_copyJMenuItemMousePressed_1", WorkAreaJTreeJPanel.jvm_copyJMenuItemMousePressed_1)

WorkAreaJTreeJPanel.jvm_deleteJMenuItemMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            selectedTreePathArray <- JR.send(this$workAreaJTree, "jm_getSelectionPaths_0")
            {
                index <- 0
                while (index < JR.alength(selectedTreePathArray)) {
                treePath <- JR.aget(selectedTreePathArray, index)
                JR.send(this, "jm_remove_1", treePath)
                JR.send(this, "jm_updateTree_0")
                JR.send(this, "jm_expand_0")
                JR.send(this, "jm_repaint_0")
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "deleteJMenuItemMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_deleteJMenuItemMousePressed_1", WorkAreaJTreeJPanel.jvm_deleteJMenuItemMousePressed_1)

WorkAreaJTreeJPanel.jvm_workAreaPropertiesJPanelMousePressed_1 <- function(this, evt) {
}
JR.defineMethod(WorkAreaJTreeJPanel.jclass, "jm_workAreaPropertiesJPanelMousePressed_1", WorkAreaJTreeJPanel.jvm_workAreaPropertiesJPanelMousePressed_1)



