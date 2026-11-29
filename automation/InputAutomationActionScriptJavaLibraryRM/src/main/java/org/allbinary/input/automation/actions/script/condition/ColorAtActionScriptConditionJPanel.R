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
# package org.allbinary.input.automation.actions.script.condition

ColorAtActionScriptConditionJPanel.jclass <- JR.newClass("ColorAtActionScriptConditionJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, colorAtActionScriptConditionInterface = NULL, blueJLabel = NULL, colorAtActionJButton = NULL, colorAtActionJDialog = NULL, colorAtXJTextField = NULL, colorAtYJTextField = NULL, colorRangeJLabel = NULL, greenJLabel = NULL, jLabel1 = NULL, locationJLabel = NULL, maxBlueJTextField = NULL, maxGreenJTextField = NULL, maxJLabel = NULL, maxRedJTextField = NULL, minBlueJTextField = NULL, minGreenJTextField = NULL, minJLabel = NULL, minRedJTextField = NULL, okJButton = NULL, redJLabel = NULL, titleJLabel = NULL, xJLabel = NULL, yJLabel = NULL), FALSE)
ColorAtActionScriptConditionJPanel.jclinitDone <- FALSE
ColorAtActionScriptConditionJPanel.jclinit <- function() {
    if (!ColorAtActionScriptConditionJPanel.jclinitDone) {
        ColorAtActionScriptConditionJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorAtActionScriptConditionJPanel.jfields <- function(this) {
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

ColorAtActionScriptConditionJPanel.jinit_1 <- function(this, colorAtActionScriptConditionInterface) {
    JPanel.jinit_0(this)
    ColorAtActionScriptConditionJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$colorAtActionScriptConditionInterface <- colorAtActionScriptConditionInterface
        JR.send(this, "jm_set_0")
    invisible(this)
}
ColorAtActionScriptConditionJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ColorAtActionScriptConditionJPanel.jclass); ColorAtActionScriptConditionJPanel.jinit_1(this, jp1); this }

ColorAtActionScriptConditionJPanel.jvm_set_0 <- function(this) {
        colorRangeInterface <- JR.send(this$colorAtActionScriptConditionInterface, "jm_getColorRangeInterface_0")
        JR.send(JR.send(this, "jm_getMinRedJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMinRed_0")))
        JR.send(JR.send(this, "jm_getMaxRedJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMaxRed_0")))
        JR.send(JR.send(this, "jm_getMinGreenJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMinGreen_0")))
        JR.send(JR.send(this, "jm_getMaxGreenJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMaxGreen_0")))
        JR.send(JR.send(this, "jm_getMinBlueJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMinBlue_0")))
        JR.send(JR.send(this, "jm_getMaxBlueJTextField_0"), "jm_setText_1", JR.str(JR.send(colorRangeInterface, "jm_getMaxBlue_0")))
        JR.send(JR.send(this, "jm_getColorAtXJTextField_0"), "jm_setText_1", JR.str(JR.get(JR.send(this$colorAtActionScriptConditionInterface, "jm_getPoint_0"), "x")))
        JR.send(JR.send(this, "jm_getColorAtYJTextField_0"), "jm_setText_1", JR.str(JR.get(JR.send(this$colorAtActionScriptConditionInterface, "jm_getPoint_0"), "y")))
        JR.send(this$colorAtActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_set_0", ColorAtActionScriptConditionJPanel.jvm_set_0)

ColorAtActionScriptConditionJPanel.jvm_update_0 <- function(this) {
        colorRangeInterface <- JR.send(this$colorAtActionScriptConditionInterface, "jm_getColorRangeInterface_0")
        JR.send(colorRangeInterface, "jm_setMinRed_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMinRedJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxRed_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMaxRedJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMinGreen_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMinGreenJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxGreen_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMaxGreenJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMinBlue_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMinBlueJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxBlue_1", JR.send(Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getMaxBlueJTextField_0"), "jm_getText_0")), "jm_intValue_0"))
        xString <- JR.send(JR.send(this, "jm_getColorAtXJTextField_0"), "jm_getText_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", xString) && JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", xString)) {
            JR.set(JR.send(this$colorAtActionScriptConditionInterface, "jm_getPoint_0"), "x", Integer.jm_parseInt_1(xString))
        }
        yString <- JR.send(JR.send(this, "jm_getColorAtYJTextField_0"), "jm_getText_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", yString) && JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", yString)) {
            JR.set(JR.send(this$colorAtActionScriptConditionInterface, "jm_getPoint_0"), "y", Integer.jm_parseInt_1(xString))
        }
        JR.send(this$colorAtActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_update_0", ColorAtActionScriptConditionJPanel.jvm_update_0)

ColorAtActionScriptConditionJPanel.jvm_getColorAtXJTextField_0 <- function(this) {
        return(this$colorAtXJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getColorAtXJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getColorAtXJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setColorAtXJTextField_1 <- function(this, colorAtXJTextField) {
        this$colorAtXJTextField <- colorAtXJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setColorAtXJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setColorAtXJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getColorAtYJTextField_0 <- function(this) {
        return(this$colorAtYJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getColorAtYJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getColorAtYJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setColorAtYJTextField_1 <- function(this, colorAtYJTextField) {
        this$colorAtYJTextField <- colorAtYJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setColorAtYJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setColorAtYJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMaxBlueJTextField_0 <- function(this) {
        return(this$maxBlueJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMaxBlueJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMaxBlueJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMaxBlueJTextField_1 <- function(this, maxBlueJTextField) {
        this$maxBlueJTextField <- maxBlueJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMaxBlueJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMaxBlueJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMaxGreenJTextField_0 <- function(this) {
        return(this$maxGreenJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMaxGreenJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMaxGreenJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMaxGreenJTextField_1 <- function(this, maxGreenJTextField) {
        this$maxGreenJTextField <- maxGreenJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMaxGreenJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMaxGreenJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMaxRedJTextField_0 <- function(this) {
        return(this$maxRedJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMaxRedJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMaxRedJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMaxRedJTextField_1 <- function(this, maxRedJTextField) {
        this$maxRedJTextField <- maxRedJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMaxRedJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMaxRedJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMinBlueJTextField_0 <- function(this) {
        return(this$minBlueJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMinBlueJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMinBlueJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMinBlueJTextField_1 <- function(this, minBlueJTextField) {
        this$minBlueJTextField <- minBlueJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMinBlueJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMinBlueJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMinGreenJTextField_0 <- function(this) {
        return(this$minGreenJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMinGreenJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMinGreenJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMinGreenJTextField_1 <- function(this, minGreenJTextField) {
        this$minGreenJTextField <- minGreenJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMinGreenJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMinGreenJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getMinRedJTextField_0 <- function(this) {
        return(this$minRedJTextField)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getMinRedJTextField_0", ColorAtActionScriptConditionJPanel.jvm_getMinRedJTextField_0)

ColorAtActionScriptConditionJPanel.jvm_setMinRedJTextField_1 <- function(this, minRedJTextField) {
        this$minRedJTextField <- minRedJTextField
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setMinRedJTextField_1", ColorAtActionScriptConditionJPanel.jvm_setMinRedJTextField_1)

ColorAtActionScriptConditionJPanel.jvm_getYJLabel_0 <- function(this) {
        return(this$yJLabel)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getYJLabel_0", ColorAtActionScriptConditionJPanel.jvm_getYJLabel_0)

ColorAtActionScriptConditionJPanel.jvm_setYJLabel_1 <- function(this, yJLabel) {
        this$yJLabel <- yJLabel
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setYJLabel_1", ColorAtActionScriptConditionJPanel.jvm_setYJLabel_1)

ColorAtActionScriptConditionJPanel.jvm_getColorAtActionJDialog_0 <- function(this) {
        return(this$colorAtActionJDialog)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_getColorAtActionJDialog_0", ColorAtActionScriptConditionJPanel.jvm_getColorAtActionJDialog_0)

ColorAtActionScriptConditionJPanel.jvm_setColorAtActionJDialog_1 <- function(this, colorAtActionJDialog) {
        this$colorAtActionJDialog <- colorAtActionJDialog
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_setColorAtActionJDialog_1", ColorAtActionScriptConditionJPanel.jvm_setColorAtActionJDialog_1)

ColorAtActionScriptConditionJPanel.jvm_initComponents_0 <- function(this) {
        this$colorAtActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$locationJLabel <- JLabel.jnew_0()
        this$colorAtXJTextField <- JTextField.jnew_0()
        this$xJLabel <- JLabel.jnew_0()
        this$yJLabel <- JLabel.jnew_0()
        this$colorAtYJTextField <- JTextField.jnew_0()
        this$colorRangeJLabel <- JLabel.jnew_0()
        this$redJLabel <- JLabel.jnew_0()
        this$minJLabel <- JLabel.jnew_0()
        this$maxJLabel <- JLabel.jnew_0()
        this$greenJLabel <- JLabel.jnew_0()
        this$blueJLabel <- JLabel.jnew_0()
        this$minRedJTextField <- JTextField.jnew_0()
        this$maxRedJTextField <- JTextField.jnew_0()
        this$maxGreenJTextField <- JTextField.jnew_0()
        this$minBlueJTextField <- JTextField.jnew_0()
        this$maxBlueJTextField <- JTextField.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$minGreenJTextField <- JTextField.jnew_0()
        this$colorAtActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$colorAtActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(350, 250))
        JR.send(this$titleJLabel, "jm_setText_1", "              Color At Action Options            ")
        JR.send(this$locationJLabel, "jm_setText_1", "Location:")
        JR.send(this$xJLabel, "jm_setText_1", "X:")
        JR.send(this$yJLabel, "jm_setText_1", "Y:")
        JR.send(this$colorRangeJLabel, "jm_setText_1", "Color Range")
        JR.send(this$redJLabel, "jm_setText_1", "Red:")
        JR.send(this$minJLabel, "jm_setText_1", "Minimum")
        JR.send(this$maxJLabel, "jm_setText_1", "Maximum")
        JR.send(this$greenJLabel, "jm_setText_1", "Green:")
        JR.send(this$blueJLabel, "jm_setText_1", "Blue:")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ColorAtActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        colorAtActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$colorAtActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$colorAtActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", colorAtActionJDialogLayout)
        JR.send(colorAtActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_1", this$okJButton), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$blueJLabel), "jm_addComponent_1", this$greenJLabel), "jm_addComponent_1", this$redJLabel), "jm_addComponent_1", this$colorRangeJLabel)), "jm_addGap_3", 29, 29, 29)), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$locationJLabel), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$xJLabel), "jm_addGap_3", 18, 18, 18))), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$minBlueJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 40, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$minGreenJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 40, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$minJLabel, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$minRedJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 40, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$colorAtXJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 40, Short.jstatic_MAX_VALUE())), "jm_addGap_3", 16, 16, 16))), "jm_addGap_3", 6, 6, 6), "jm_addComponent_1", this$yJLabel), "jm_addGap_3", 24, 24, 24), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_5", this$maxJLabel, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 1, 1, 1), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addComponent_2", this$maxBlueJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_5", this$maxRedJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 43, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$maxGreenJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_PREFERRED_SIZE(), 43, GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addComponent_5", this$colorAtYJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 44, Short.jstatic_MAX_VALUE())), "jm_addGap_3", 22, 22, 22)), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$titleJLabel), "jm_addGap_3", 33, 33, 33)))))
        JR.send(colorAtActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$titleJLabel), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 15, 15, 15), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$xJLabel), "jm_addComponent_1", this$locationJLabel), "jm_addComponent_4", this$colorAtXJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$yJLabel)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$minJLabel), "jm_addComponent_1", this$colorRangeJLabel)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$minRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$redJLabel)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$greenJLabel), "jm_addComponent_4", this$minGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$blueJLabel), "jm_addComponent_4", this$minBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 17, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$okJButton)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(colorAtActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 14, 14, 14), "jm_addComponent_4", this$colorAtYJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$maxJLabel), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$maxRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$maxGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$maxBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addContainerGap_0")))
        JR.send(this, "jm_setPreferredSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$colorAtActionJButton, "jm_setText_1", "Edit")
        JR.send(this$colorAtActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ColorAtActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_colorAtActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Color At:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 15, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$colorAtActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$colorAtActionJButton)))
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_initComponents_0", ColorAtActionScriptConditionJPanel.jvm_initComponents_0)

ColorAtActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_update_0")
        JR.send(JR.send(this, "jm_getColorAtActionJDialog_0"), "jm_setVisible_1", FALSE)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_okJButtonActionPerformed_1", ColorAtActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1)

ColorAtActionScriptConditionJPanel.jvm_colorAtActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getColorAtActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(ColorAtActionScriptConditionJPanel.jclass, "jm_colorAtActionJButtonActionPerformed_1", ColorAtActionScriptConditionJPanel.jvm_colorAtActionJButtonActionPerformed_1)



