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
# package org.allbinary.graphics.j2me.dialog

NewWorkAreaJDialog.jclass <- JR.newClass("NewWorkAreaJDialog", function() JDialog.jclass, function() list(),
    list(parent = NULL, dimension = NULL, xSizeJTextField = NULL, ySizeJTextField = NULL, nameJTextField = NULL), FALSE)
NewWorkAreaJDialog.jclinitDone <- FALSE
NewWorkAreaJDialog.jclinit <- function() {
    if (!NewWorkAreaJDialog.jclinitDone) {
        NewWorkAreaJDialog.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewWorkAreaJDialog.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NewWorkAreaJDialog.jinit_4 <- function(this, parent, modal, dimension, newName) {
        JDialog.jinit_2(this, parent, modal)
        NewWorkAreaJDialog.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_initComponents_0")
            this$parent <- parent
            this$xSizeJTextField <- JTextField.jnew_1("12")
            this$ySizeJTextField <- JTextField.jnew_1("12")
            this$nameJTextField <- JTextField.jnew_1(newName)
            this$dimension <- dimension
            submitButton <- JButton.jnew_1("Ok")
            JR.send(submitButton, "jm_addActionListener_1", local({
                jaclass <- JR.newClass("NewWorkAreaJDialog$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
                JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                    jcaught2 <- tryCatch({
                        JR.send(this, "jm_disposeNewDialog_0")
                        NULL
                    }, error = function(jerror) JR.caught(jerror))
                    if (!is.null(jcaught2)) {
                        if (JR.instanceOf(jcaught2, Exception.jclass)) {
                            e <- jcaught2
                        invisible(NULL)
                        } else JR.throw(jcaught2)
                    }
})
                jself <- JR.newObject(jaclass)
                jself$.jouter <- this
                ActionListener.jinit_0(jself)
                jself
            }))
            JR.send(this, "jm_setSize_2", 150, 100)
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", GridLayout.jnew_2(5, 2))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", JLabel.jnew_1("Please enter"))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", JLabel.jnew_1(" the size."))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", JLabel.jnew_1("Name:"))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", this$nameJTextField)
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", JLabel.jnew_1("X: "))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", this$xSizeJTextField)
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", JLabel.jnew_1("Y: "))
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", this$ySizeJTextField)
            JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", submitButton)
            JR.send(this, "jm_show_0")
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
NewWorkAreaJDialog.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(NewWorkAreaJDialog.jclass); NewWorkAreaJDialog.jinit_4(this, jp1, jp2, jp3, jp4); this }

NewWorkAreaJDialog.jvm_disposeNewDialog_0 <- function(this) {
        jcaught1 <- tryCatch({
            canvasWidth <- JR.send(this$xSizeJTextField, "jm_getText_0")
            canvasHeight <- JR.send(this$ySizeJTextField, "jm_getText_0")
            newName <- JR.send(this$nameJTextField, "jm_getText_0")
            if (is.null(newName)) {
                JR.throw(GraphicsException.jnew_3("No Name", this, "disposeNewDialog"))
            }
            workAreaJPanel <- WorkAreaJPanel.jnew_4(newName, this$dimension, JR.send(canvasWidth, "jm_intValue_0"), JR.send(canvasHeight, "jm_intValue_0"))
            JR.send(workAreaJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
            JR.send(this$parent, "jm_add_1", workAreaJPanel)
            JR.send(this, "jm_dispose_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(NewWorkAreaJDialog.jclass, "jm_disposeNewDialog_0", NewWorkAreaJDialog.jvm_disposeNewDialog_0)

NewWorkAreaJDialog.jvm_initComponents_0 <- function(this) {
        JR.send(this, "jm_addWindowListener_1", local({
            jaclass <- JR.newClass("NewWorkAreaJDialog$Anonymous", function() WindowAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_windowClosing_1", function(this, evt) {
                JR.send(this, "jm_closeDialog_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            WindowAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(NewWorkAreaJDialog.jclass, "jm_initComponents_0", NewWorkAreaJDialog.jvm_initComponents_0)

NewWorkAreaJDialog.jvm_closeDialog_1 <- function(this, evt) {
        JR.send(this, "jm_setVisible_1", FALSE)
        JR.send(this, "jm_dispose_0")
}
JR.defineMethod(NewWorkAreaJDialog.jclass, "jm_closeDialog_1", NewWorkAreaJDialog.jvm_closeDialog_1)

NewWorkAreaJDialog.jm_main_1 <- function(args) {
        jcaught1 <- tryCatch({
            JR.send(NewWorkAreaJDialog.jnew_4(MyFrame.jnew_0(), TRUE, Dimension.jnew_2(100, 100), "testing"), "jm_show_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}



