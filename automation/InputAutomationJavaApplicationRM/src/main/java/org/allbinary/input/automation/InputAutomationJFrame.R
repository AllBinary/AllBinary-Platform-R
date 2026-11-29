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
# package org.allbinary.input.automation

InputAutomationJFrame.jclass <- JR.newClass("InputAutomationJFrame", function() JFrame.jclass, function() list(InputAutomationConfigurationModuleChangeListener.jclass, InputAutomationRobotChangeListener.jclass, HelpSetListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputAutomationModuleConfigurations = NULL, inputAutomationModuleFactory = NULL, inputAutomationModuleInterface = NULL, runnableInterface = NULL, thread = NULL, helpSet = NULL, uri = NULL, aboutJMenuItem = NULL, automationModuleConfigurationJPanel = NULL, gameRobotJTabbedPane = NULL, helpJMenuItem = NULL, inputAutomationModuleJList = NULL, inputAutomationModuleJPanel = NULL, jScrollPane1 = NULL, mainJMenuBar = NULL, modulesJMenuItem = NULL, noModuleSelectedJDialog = NULL, noModuleSelectedJLabel = NULL, optionsJMenu = NULL, processingJMenu = NULL, startJMenuItem = NULL, stopJMenuItem = NULL, stopOnFocusJCheckBoxMenuItem = NULL, subscriptionJMenuItem = NULL, toolsJMenu = NULL, updatesJMenuItem = NULL), FALSE)
InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME <- NULL
InputAutomationJFrame.jclinitDone <- FALSE
InputAutomationJFrame.jclinit <- function() {
    if (!InputAutomationJFrame.jclinitDone) {
        InputAutomationJFrame.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME <- function() { InputAutomationJFrame.jclinit(); InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME }
InputAutomationJFrame.jsetstatic_INPUTAUTOMATION_JFRAME <- function(jvalue) { InputAutomationJFrame.jclinit(); InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME <<- jvalue; invisible(jvalue) }

InputAutomationJFrame.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$inputAutomationModuleConfigurations <- InputAutomationModuleConfigurations.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$uri <- URI.jnew_1("http://geocities.com/allbinary/")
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
    invisible(NULL)
}

InputAutomationJFrame.jinit_0 <- function(this) {
    JFrame.jinit_0(this)
    InputAutomationJFrame.jfields(this)
        JR.send(this, "jm_initComponents_0")
        url <- JR.send(JR.className(this), "jm_getResource_1", "/help/Help.hs")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("URL: ", JR.str(url)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$helpSet <- JR.send(JavaHelpUtil.jm_getInstance_0(), "jm_getHelpSet_1", url)
        url <- JR.send(JR.className(this), "jm_getResource_1", "/resources/allbinaryicon8bit.jpg")
        imageIcon <- ImageIcon.jnew_1(url)
        JR.send(this, "jm_setIconImage_1", JR.send(imageIcon, "jm_getImage_0"))
        JR.send(this, "jm_init_0")
    invisible(this)
}
InputAutomationJFrame.jnew_0 <- function() { this <- JR.newObject(InputAutomationJFrame.jclass); InputAutomationJFrame.jinit_0(this); this }

InputAutomationJFrame.jvm_helpSetAdded_1 <- function(this, helpSetEvent) {
        JR.send(this$helpSet, "jm_add_1", JR.send(helpSetEvent, "jm_getHelpSet_0"))
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_helpSetAdded_1", InputAutomationJFrame.jvm_helpSetAdded_1)

InputAutomationJFrame.jvm_helpSetRemoved_1 <- function(this, helpSetEvent) {
        JR.send(this$helpSet, "jm_remove_1", JR.send(helpSetEvent, "jm_getHelpSet_0"))
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_helpSetRemoved_1", InputAutomationJFrame.jvm_helpSetRemoved_1)

InputAutomationJFrame.jvm_init_0 <- function(this) {
        inputAutomationConfigurationFactory <- InputAutomationConfigurationFactory.jm_getInstance_0()
        JR.send(inputAutomationConfigurationFactory, "jm_init_1", InputAutomationClientInformationFactory.jm_getInstance_0())
        inputAutomationModuleConfigurationList <- JR.send(JR.get(inputAutomationConfigurationFactory, "inputAutomationConfiguration"), "jm_getInputAutomationModuleConfigurationList_0")
        if (is.null(inputAutomationModuleConfigurationList)) {
            invisible(NULL)
        } else {
            this$inputAutomationModuleConfigurations <- InputAutomationModuleConfigurations.jnew_1(inputAutomationModuleConfigurationList)
        }
        this$inputAutomationModuleFactory <- InputAutomationModuleFactoryFactory.jnew_2(this$inputAutomationModuleConfigurations, this)
        JR.send((JListSwingWorker.jnew_2(this$inputAutomationModuleJList, JR.send(this$inputAutomationModuleFactory, "jm_getListModel_0"))), "jm_execute_0")
        JR.send(this$gameRobotJTabbedPane, "jm_setEnabledAt_2", 1, FALSE)
        JR.send(this$gameRobotJTabbedPane, "jm_setSelectedIndex_1", 0)
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_init_0", InputAutomationJFrame.jvm_init_0)

InputAutomationJFrame.jvm_initComponents_0 <- function(this) {
        this$noModuleSelectedJDialog <- JDialog.jnew_0()
        this$noModuleSelectedJLabel <- JLabel.jnew_0()
        this$gameRobotJTabbedPane <- JTabbedPane.jnew_0()
        this$inputAutomationModuleJPanel <- JPanel.jnew_0()
        this$jScrollPane1 <- JScrollPane.jnew_0()
        this$inputAutomationModuleJList <- JList.jnew_0()
        this$automationModuleConfigurationJPanel <- JPanel.jnew_0()
        this$mainJMenuBar <- JMenuBar.jnew_0()
        this$processingJMenu <- JMenu.jnew_0()
        this$startJMenuItem <- JMenuItem.jnew_0()
        this$stopJMenuItem <- JMenuItem.jnew_0()
        this$optionsJMenu <- JMenu.jnew_0()
        this$stopOnFocusJCheckBoxMenuItem <- JCheckBoxMenuItem.jnew_0()
        this$toolsJMenu <- JMenu.jnew_0()
        this$helpJMenuItem <- JMenuItem.jnew_0()
        this$updatesJMenuItem <- JMenuItem.jnew_0()
        this$subscriptionJMenuItem <- JMenuItem.jnew_0()
        this$modulesJMenuItem <- JMenuItem.jnew_0()
        this$aboutJMenuItem <- JMenuItem.jnew_0()
        JR.send(this$noModuleSelectedJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(200, 100))
        JR.send(this$noModuleSelectedJLabel, "jm_setText_1", "Please Select A Module")
        noModuleSelectedJDialogLayout <- GroupLayout.jnew_1(JR.send(this$noModuleSelectedJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$noModuleSelectedJDialog, "jm_getContentPane_0"), "jm_setLayout_1", noModuleSelectedJDialogLayout)
        JR.send(noModuleSelectedJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(noModuleSelectedJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(noModuleSelectedJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$noModuleSelectedJLabel), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
        JR.send(noModuleSelectedJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(noModuleSelectedJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_5", this$noModuleSelectedJLabel, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 48, Short.jstatic_MAX_VALUE()))
        JR.send(this, "jm_setDefaultCloseOperation_1", WindowConstants.jstatic_EXIT_ON_CLOSE())
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(325, 215))
        JR.send(this, "jm_setResizable_1", FALSE)
        JR.send(this, "jm_addWindowFocusListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() WindowFocusListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_windowGainedFocus_1", function(this, evt) {
                JR.send(this, "jm_formWindowGainedFocus_1", evt)
})
            JR.defineMethod(jaclass, "jm_windowLostFocus_1", function(this, evt) {
                JR.send(this, "jm_formWindowLostFocus_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            WindowFocusListener.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_addFocusListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() FocusAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_focusGained_1", function(this, evt) {
                JR.send(this, "jm_formFocusGained_1", evt)
})
            JR.defineMethod(jaclass, "jm_focusLost_1", function(this, evt) {
                JR.send(this, "jm_formFocusLost_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            FocusAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$gameRobotJTabbedPane, "jm_setMinimumSize_1", Dimension.jnew_2(320, 200))
        JR.send(this$inputAutomationModuleJList, "jm_setMinimumSize_1", Dimension.jnew_2(200, 0))
        JR.send(this$inputAutomationModuleJList, "jm_addListSelectionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ListSelectionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_valueChanged_1", function(this, evt) {
                JR.send(this, "jm_inputAutomationModuleJListValueChanged_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ListSelectionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jScrollPane1, "jm_setViewportView_1", this$inputAutomationModuleJList)
        inputAutomationModuleJPanelLayout <- GroupLayout.jnew_1(this$inputAutomationModuleJPanel)
        JR.send(this$inputAutomationModuleJPanel, "jm_setLayout_1", inputAutomationModuleJPanelLayout)
        JR.send(inputAutomationModuleJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(inputAutomationModuleJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(inputAutomationModuleJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jScrollPane1, GroupLayout.jstatic_PREFERRED_SIZE(), 199, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_2", 367, Short.jstatic_MAX_VALUE())))
        JR.send(inputAutomationModuleJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(inputAutomationModuleJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(inputAutomationModuleJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jScrollPane1, GroupLayout.jstatic_PREFERRED_SIZE(), 330, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
        JR.send(this$gameRobotJTabbedPane, "jm_addTab_2", "Modules", this$inputAutomationModuleJPanel)
        automationModuleConfigurationJPanelLayout <- GroupLayout.jnew_1(this$automationModuleConfigurationJPanel)
        JR.send(this$automationModuleConfigurationJPanel, "jm_setLayout_1", automationModuleConfigurationJPanelLayout)
        JR.send(automationModuleConfigurationJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(automationModuleConfigurationJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 566, Short.jstatic_MAX_VALUE()))
        JR.send(automationModuleConfigurationJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(automationModuleConfigurationJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 334, Short.jstatic_MAX_VALUE()))
        JR.send(this$gameRobotJTabbedPane, "jm_addTab_2", "Configuration", this$automationModuleConfigurationJPanel)
        JR.send(this$processingJMenu, "jm_setText_1", "Processing")
        JR.send(this$processingJMenu, "jm_setToolTipText_1", "Set module processing state")
        JR.send(this$startJMenuItem, "jm_setText_1", JR.get(this$commonStrings, "START"))
        JR.send(this$startJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_startJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$startJMenuItem)
        JR.send(this$stopJMenuItem, "jm_setText_1", "Stop")
        JR.send(this$stopJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_stopJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$stopJMenuItem)
        JR.send(this$mainJMenuBar, "jm_add_1", this$processingJMenu)
        JR.send(this$optionsJMenu, "jm_setText_1", "Options")
        JR.send(this$optionsJMenu, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_optionsJMenuActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$stopOnFocusJCheckBoxMenuItem, "jm_setSelected_1", TRUE)
        JR.send(this$stopOnFocusJCheckBoxMenuItem, "jm_setEnabled_1", FALSE)
        JR.send(this$stopOnFocusJCheckBoxMenuItem, "jm_setLabel_1", "Stop Module On Focus")
        JR.send(this$stopOnFocusJCheckBoxMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$optionsJMenu, "jm_add_1", this$stopOnFocusJCheckBoxMenuItem)
        JR.send(this$mainJMenuBar, "jm_add_1", this$optionsJMenu)
        JR.send(this$toolsJMenu, "jm_setText_1", "Help")
        JR.send(this$helpJMenuItem, "jm_setText_1", "Help")
        JR.send(this$helpJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_helpJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$toolsJMenu, "jm_add_1", this$helpJMenuItem)
        JR.send(this$updatesJMenuItem, "jm_setText_1", "Updates")
        JR.send(this$updatesJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_updatesJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$toolsJMenu, "jm_add_1", this$updatesJMenuItem)
        JR.send(this$subscriptionJMenuItem, "jm_setText_1", "Subscription")
        JR.send(this$subscriptionJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_subscriptionJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$toolsJMenu, "jm_add_1", this$subscriptionJMenuItem)
        JR.send(this$modulesJMenuItem, "jm_setText_1", "Module Manager")
        JR.send(this$modulesJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_modulesJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$toolsJMenu, "jm_add_1", this$modulesJMenuItem)
        JR.send(this$aboutJMenuItem, "jm_setText_1", "About")
        JR.send(this$aboutJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_aboutJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$toolsJMenu, "jm_add_1", this$aboutJMenuItem)
        JR.send(this$mainJMenuBar, "jm_add_1", this$toolsJMenu)
        JR.send(this, "jm_setJMenuBar_1", this$mainJMenuBar)
        layout <- GroupLayout.jnew_1(JR.send(this, "jm_getContentPane_0"))
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_5", this$gameRobotJTabbedPane, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 571, Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_5", this$gameRobotJTabbedPane, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 359, Short.jstatic_MAX_VALUE()))
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_initComponents_0", InputAutomationJFrame.jvm_initComponents_0)

InputAutomationJFrame.jvm_subscriptionJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(Desktop.jm_getDesktop_0(), "jm_browse_1", this$uri)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "subscriptionJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_subscriptionJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_subscriptionJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_updatesJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(Desktop.jm_getDesktop_0(), "jm_browse_1", this$uri)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updatesJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_updatesJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_updatesJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_aboutJMenuItemActionPerformed_1 <- function(this, evt) {
        textJDialog <- BasicTextJDialog.jnew_1("Copyright (c) 2002-2007 AllBinary")
        JR.send(textJDialog, "jm_setVisible_1", TRUE)
        JR.send(textJDialog, "jm_setLocationRelativeTo_1", this)
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_aboutJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_aboutJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_modulesJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(DesktopBundle.jnew_0(), "jm_start_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "modulesJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_modulesJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_modulesJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_helpJMenuItemActionPerformed_1 <- function(this, evt) {
        JR.send(JavaHelpUtil.jm_getInstance_0(), "jm_show_1", this$helpSet)
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_helpJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_helpJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1", InputAutomationJFrame.jvm_stopOnFocusJCheckBoxMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_optionsJMenuActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_optionsJMenuActionPerformed_1", InputAutomationJFrame.jvm_optionsJMenuActionPerformed_1)

InputAutomationJFrame.jvm_formWindowLostFocus_1 <- function(this, evt) {
        JR.send(this$logUtil, "jm_putF_3", "Nothing", this, "focusLost")
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_formWindowLostFocus_1", InputAutomationJFrame.jvm_formWindowLostFocus_1)

InputAutomationJFrame.jvm_formWindowGainedFocus_1 <- function(this, evt) {
        if (JR.send(this$stopOnFocusJCheckBoxMenuItem, "jm_isSelected_0")) {
            JR.send(this$logUtil, "jm_putF_3", "Stopping", this, "focusGained")
            if (!is.null(this$runnableInterface)) {
                JR.send(this$runnableInterface, "jm_setRunning_1", FALSE)
            }
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_formWindowGainedFocus_1", InputAutomationJFrame.jvm_formWindowGainedFocus_1)

InputAutomationJFrame.jvm_formFocusLost_1 <- function(this, evt) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_formFocusLost_1", InputAutomationJFrame.jvm_formFocusLost_1)

InputAutomationJFrame.jvm_formFocusGained_1 <- function(this, evt) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_formFocusGained_1", InputAutomationJFrame.jvm_formFocusGained_1)

InputAutomationJFrame.jvm_inputAutomationModuleJListValueChanged_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            gameAutomationRobotModuleNameString <- JR.send(this$inputAutomationModuleJList, "jm_getSelectedValue_0")
            if (!is.null(gameAutomationRobotModuleNameString)) {
                this$inputAutomationModuleInterface <- JR.send(this$inputAutomationModuleFactory, "jm_getInstance_1", gameAutomationRobotModuleNameString)
                JR.send(JR.send(this, "jm_getAutomationModuleConfigurationJPanel_0"), "jm_removeAll_0")
                layout <- JR.send(JR.send(this, "jm_getAutomationModuleConfigurationJPanel_0"), "jm_getLayout_0")
                JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 395, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this$inputAutomationModuleInterface, "jm_getConfigurationJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
                JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 256, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this$inputAutomationModuleInterface, "jm_getConfigurationJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
                JR.send(this$gameRobotJTabbedPane, "jm_setEnabledAt_2", 1, TRUE)
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Setting Module: ", JR.str(gameAutomationRobotModuleNameString))), " and Configuration JPanel"), this, "gameAutomationRobotModuleJListValueChanged")
            } else {
                JR.send(this$logUtil, "jm_putF_3", "Module name was null", this, "gameAutomationRobotModuleJListValueChanged")
                JR.send(this$gameRobotJTabbedPane, "jm_setEnabledAt_2", 1, FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "gameAutomationRobotModuleJListValueChanged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_inputAutomationModuleJListValueChanged_1", InputAutomationJFrame.jvm_inputAutomationModuleJListValueChanged_1)

InputAutomationJFrame.jvm_stopJMenuItemActionPerformed_1 <- function(this, evt) {
        if (!is.null(this$runnableInterface)) {
            JR.send(this$runnableInterface, "jm_setRunning_1", FALSE)
        } else {
            JR.send(this$noModuleSelectedJDialog, "jm_setVisible_1", TRUE)
            JR.send(this$noModuleSelectedJDialog, "jm_setLocationRelativeTo_1", this)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_stopJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_stopJMenuItemActionPerformed_1)

InputAutomationJFrame.jvm_startJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "startJMenuItemActionPerformed")
            if (!is.null(this$inputAutomationModuleInterface)) {
                this$runnableInterface <- JR.send(this$inputAutomationModuleInterface, "jm_getInstance_0")
                if (!is.null(this$runnableInterface)) {
                    this$thread <- Thread.jnew_1(this$runnableInterface)
                    JR.send(this$thread, "jm_setPriority_1", JR.i32(Thread.jstatic_MIN_PRIORITY() + 1))
                    JR.send(this$thread, "jm_start_0")
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "Runnnable was null", this, "startJMenuItemActionPerformed")
                    JR.send(this$noModuleSelectedJDialog, "jm_setVisible_1", TRUE)
                    JR.send(this$noModuleSelectedJDialog, "jm_setLocationRelativeTo_1", this)
                }
            } else {
                JR.send(this$logUtil, "jm_putF_3", "InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed")
                JR.send(this$noModuleSelectedJDialog, "jm_setVisible_1", TRUE)
                JR.send(this$noModuleSelectedJDialog, "jm_setLocationRelativeTo_1", this)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "startJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_startJMenuItemActionPerformed_1", InputAutomationJFrame.jvm_startJMenuItemActionPerformed_1)

InputAutomationJFrame.jm_getInstance_0 <- function() {
        return(InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME())
}

InputAutomationJFrame.jm_destroy_0 <- function() {
        JR.send(InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME(), "jm_setVisible_1", FALSE)
}

InputAutomationJFrame.jm_create_1 <- function(inputAutomationBundleActivatorListenerInterface) {
        LogConfigTypeFactory.jm_getInstance_0()
        appUrlGlobals <- AppUrlGlobals.jnew_0()
        JR.send(appUrlGlobals, "jm_setWebappPath_1", "G:/mnt/bc/mydev/work_automation/automation/run/")
        URLGLOBALS.jm_init_1(appUrlGlobals)
        WebappClassLoaderInfo.jm_setLoader_1(JR.send(JR.className(appUrlGlobals), "jm_getClassLoader_0"))
        EventQueue.jm_invokeLater_1(local({
            jaclass <- JR.newClass("InputAutomationJFrame$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                commonStrings <- CommonStrings.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    JR.send(logUtil, "jm_putF_3", "Running", this, JR.get(commonStrings, "RUN"))
                    InputAutomationJFrame.jsetstatic_INPUTAUTOMATION_JFRAME(InputAutomationJFrame.jnew_0())
                    JR.send(InputRobotFactory.jm_getInstance_0(), "jm_addListener_1", InputAutomationJFrame.jm_getInstance_0())
                    if (!is.null(inputAutomationBundleActivatorListenerInterface)) {
                        JR.send(inputAutomationBundleActivatorListenerInterface, "jm_registerAsService_0")
                        JR.send(inputAutomationBundleActivatorListenerInterface, "jm_useServices_0")
                    }
                    JR.send(InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME(), "jm_setVisible_1", TRUE)
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- NULL
            ARunnable.jinit_0(jself)
            jself
        }))
}

InputAutomationJFrame.jm_main_1 <- function(args) {
        InputAutomationJFrame.jm_create_1(NULL)
}

InputAutomationJFrame.jvm_getAutomationModuleConfigurationJPanel_0 <- function(this) {
        return(this$automationModuleConfigurationJPanel)
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_getAutomationModuleConfigurationJPanel_0", InputAutomationJFrame.jvm_getAutomationModuleConfigurationJPanel_0)

InputAutomationJFrame.jvm_setAutomationModuleConfigurationJPanel_1 <- function(this, automationModuleConfigurationJPanel) {
        this$automationModuleConfigurationJPanel <- automationModuleConfigurationJPanel
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_setAutomationModuleConfigurationJPanel_1", InputAutomationJFrame.jvm_setAutomationModuleConfigurationJPanel_1)

InputAutomationJFrame.jvm_onAdd_1 <- function(this, jp1) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_onAdd_1", InputAutomationJFrame.jvm_onAdd_1)

InputAutomationJFrame.jvm_onRemove_1 <- function(this, jp1) {
}
JR.defineMethod(InputAutomationJFrame.jclass, "jm_onRemove_1", InputAutomationJFrame.jvm_onRemove_1)



