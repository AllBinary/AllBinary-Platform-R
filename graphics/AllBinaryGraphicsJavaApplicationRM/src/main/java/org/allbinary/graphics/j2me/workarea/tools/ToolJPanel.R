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

ToolJPanel.jclass <- JR.newClass("ToolJPanel", function() JPanel.jclass, function() list(),
    list(arcJButton = NULL, charJButton = NULL, colorJList = NULL, colorJPanel = NULL, dottedArcJButton = NULL, dottedFillArcJButton = NULL, dottedFillRectJButton = NULL, dottedFillRountRectJButton = NULL, dottedLineJButton = NULL, dottedRectButton = NULL, fillArcJButton = NULL, fillRectJButton = NULL, fillRoundRectJButton = NULL, imageJButton = NULL, lineJButton = NULL, rectJButton = NULL, roundRectJButton = NULL, stringJButton = NULL), FALSE)
ToolJPanel.jclinitDone <- FALSE
ToolJPanel.jclinit <- function() {
    if (!ToolJPanel.jclinitDone) {
        ToolJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ToolJPanel.jfields <- function(this) {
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

ToolJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    ToolJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
ToolJPanel.jnew_0 <- function() { this <- JR.newObject(ToolJPanel.jclass); ToolJPanel.jinit_0(this); this }

ToolJPanel.jvm_initComponents_0 <- function(this) {
        this$lineJButton <- JButton.jnew_0()
        this$rectJButton <- JButton.jnew_0()
        this$arcJButton <- JButton.jnew_0()
        this$stringJButton <- JButton.jnew_0()
        this$charJButton <- JButton.jnew_0()
        this$roundRectJButton <- JButton.jnew_0()
        this$imageJButton <- JButton.jnew_0()
        this$fillArcJButton <- JButton.jnew_0()
        this$fillRectJButton <- JButton.jnew_0()
        this$fillRoundRectJButton <- JButton.jnew_0()
        this$dottedLineJButton <- JButton.jnew_0()
        this$dottedRectButton <- JButton.jnew_0()
        this$dottedArcJButton <- JButton.jnew_0()
        this$dottedFillRectJButton <- JButton.jnew_0()
        this$dottedFillArcJButton <- JButton.jnew_0()
        this$dottedFillRountRectJButton <- JButton.jnew_0()
        this$colorJPanel <- JPanel.jnew_0()
        this$colorJList <- JList.jnew_0()
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(17, 1))
        JR.send(this$lineJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$lineJButton, "jm_setText_1", LinesGraphicItem.jm_getStaticName_0())
        JR.send(this$lineJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mouseClicked_1", function(this, evt) {
                JR.send(this, "jm_lineJButtonMouseClicked_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$lineJButton)
        JR.send(this$rectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$rectJButton, "jm_setText_1", "Rect")
        JR.send(this$rectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mouseClicked_1", function(this, evt) {
                JR.send(this, "jm_rectJButtonMouseClicked_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$rectJButton)
        JR.send(this$arcJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$arcJButton, "jm_setText_1", "Arc")
        JR.send(this$arcJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_arcJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$arcJButton)
        JR.send(this$stringJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$stringJButton, "jm_setText_1", "String")
        JR.send(this$stringJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_stringJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$stringJButton)
        JR.send(this$charJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$charJButton, "jm_setText_1", "Char")
        JR.send(this$charJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_charJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$charJButton)
        JR.send(this$roundRectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$roundRectJButton, "jm_setText_1", "Round Rect")
        JR.send(this$roundRectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_roundRectJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$roundRectJButton)
        JR.send(this$imageJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$imageJButton, "jm_setText_1", "Image")
        JR.send(this$imageJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_imageJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$imageJButton)
        JR.send(this$fillArcJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$fillArcJButton, "jm_setText_1", "Fill Arc")
        JR.send(this$fillArcJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_fillArcJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$fillArcJButton)
        JR.send(this$fillRectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$fillRectJButton, "jm_setText_1", "Fill Rect")
        JR.send(this$fillRectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_fillRectJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$fillRectJButton)
        JR.send(this$fillRoundRectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$fillRoundRectJButton, "jm_setText_1", "Fill Rnd Rect")
        JR.send(this$fillRoundRectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_fillRoundRectJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$fillRoundRectJButton)
        JR.send(this$dottedLineJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedLineJButton, "jm_setText_1", "Dot Line")
        JR.send(this$dottedLineJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedLineJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedLineJButton)
        JR.send(this$dottedRectButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedRectButton, "jm_setText_1", "Dot Rect")
        JR.send(this$dottedRectButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedRectButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedRectButton)
        JR.send(this$dottedArcJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedArcJButton, "jm_setText_1", "Dot Arc")
        JR.send(this$dottedArcJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedArcJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedArcJButton)
        JR.send(this$dottedFillRectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedFillRectJButton, "jm_setText_1", "Dot Fill Rect")
        JR.send(this$dottedFillRectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedFillRectJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedFillRectJButton)
        JR.send(this$dottedFillArcJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedFillArcJButton, "jm_setText_1", "Dot Fill Arc")
        JR.send(this$dottedFillArcJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedFillArcJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedFillArcJButton)
        JR.send(this$dottedFillRountRectJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$dottedFillRountRectJButton, "jm_setText_1", "Dot Fill Rnd Rect")
        JR.send(this$dottedFillRountRectJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("ToolJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_dottedFillRountRectJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$dottedFillRountRectJButton)
        JR.send(this$colorJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this$colorJPanel, "jm_add_1", this$colorJList)
        JR.send(this, "jm_add_1", this$colorJPanel)
}
JR.defineMethod(ToolJPanel.jclass, "jm_initComponents_0", ToolJPanel.jvm_initComponents_0)

ToolJPanel.jvm_dottedFillRountRectJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedFillRountRectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedFillRountRectJButtonMousePressed_1", ToolJPanel.jvm_dottedFillRountRectJButtonMousePressed_1)

ToolJPanel.jvm_dottedFillArcJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedFillArcJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedFillArcJButtonMousePressed_1", ToolJPanel.jvm_dottedFillArcJButtonMousePressed_1)

ToolJPanel.jvm_dottedFillRectJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedFillRectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedFillRectJButtonMousePressed_1", ToolJPanel.jvm_dottedFillRectJButtonMousePressed_1)

ToolJPanel.jvm_dottedArcJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedArcJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedArcJButtonMousePressed_1", ToolJPanel.jvm_dottedArcJButtonMousePressed_1)

ToolJPanel.jvm_dottedRectButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedRectButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedRectButtonMousePressed_1", ToolJPanel.jvm_dottedRectButtonMousePressed_1)

ToolJPanel.jvm_dottedLineJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$dottedLineJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_dottedLineJButtonMousePressed_1", ToolJPanel.jvm_dottedLineJButtonMousePressed_1)

ToolJPanel.jvm_fillRoundRectJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$fillRoundRectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_fillRoundRectJButtonMousePressed_1", ToolJPanel.jvm_fillRoundRectJButtonMousePressed_1)

ToolJPanel.jvm_fillRectJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$fillRectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_fillRectJButtonMousePressed_1", ToolJPanel.jvm_fillRectJButtonMousePressed_1)

ToolJPanel.jvm_fillArcJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$fillArcJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_fillArcJButtonMousePressed_1", ToolJPanel.jvm_fillArcJButtonMousePressed_1)

ToolJPanel.jvm_imageJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$imageJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_imageJButtonMousePressed_1", ToolJPanel.jvm_imageJButtonMousePressed_1)

ToolJPanel.jvm_roundRectJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$roundRectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_roundRectJButtonMousePressed_1", ToolJPanel.jvm_roundRectJButtonMousePressed_1)

ToolJPanel.jvm_charJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$charJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_charJButtonMousePressed_1", ToolJPanel.jvm_charJButtonMousePressed_1)

ToolJPanel.jvm_stringJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$stringJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_stringJButtonMousePressed_1", ToolJPanel.jvm_stringJButtonMousePressed_1)

ToolJPanel.jvm_arcJButtonMousePressed_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$arcJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_arcJButtonMousePressed_1", ToolJPanel.jvm_arcJButtonMousePressed_1)

ToolJPanel.jvm_rectJButtonMouseClicked_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$rectJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_rectJButtonMouseClicked_1", ToolJPanel.jvm_rectJButtonMouseClicked_1)

ToolJPanel.jvm_lineJButtonMouseClicked_1 <- function(this, evt) {
        JR.send(ToolFactory.jm_getInstance_0(), "jm_setSelectedTool_1", JR.send(this$lineJButton, "jm_getText_0"))
}
JR.defineMethod(ToolJPanel.jclass, "jm_lineJButtonMouseClicked_1", ToolJPanel.jvm_lineJButtonMouseClicked_1)



