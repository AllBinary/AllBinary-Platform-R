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
# package org.allbinary.image.gui

ImageAnalysisResultsJPanel.jclass <- JR.newClass("ImageAnalysisResultsJPanel", function() JPanel.jclass, function() list(),
    list(avgBlueJTextField = NULL, avgGreenJTextField = NULL, avgRedJTextField = NULL, jComboBox1 = NULL, jLabel1 = NULL, jLabel10 = NULL, jLabel11 = NULL, jLabel12 = NULL, jLabel13 = NULL, jLabel2 = NULL, jLabel3 = NULL, jLabel4 = NULL, jLabel5 = NULL, jLabel6 = NULL, jLabel7 = NULL, jLabel8 = NULL, jLabel9 = NULL, matchingPixelsJTextField = NULL, maxBlueJTextField = NULL, maxGreenJTextField = NULL, maxRedJTextField = NULL, minBlueJTextField = NULL, minGreenJTextField = NULL, minRedJTextField = NULL, percentMatchingJTextField = NULL, totalPixelsJTextField = NULL), FALSE)
ImageAnalysisResultsJPanel.jclinitDone <- FALSE
ImageAnalysisResultsJPanel.jclinit <- function() {
    if (!ImageAnalysisResultsJPanel.jclinitDone) {
        ImageAnalysisResultsJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageAnalysisResultsJPanel.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageAnalysisResultsJPanel.jinit_1 <- function(this, imageAnalysisResultsArray) {
    JPanel.jinit_0(this)
    ImageAnalysisResultsJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        imageAnalysisResults <- JR.aget(imageAnalysisResultsArray, 0)
        JR.send(this, "jm_updateImageColorRangeResults_1", imageAnalysisResults)
    invisible(this)
}
ImageAnalysisResultsJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ImageAnalysisResultsJPanel.jclass); ImageAnalysisResultsJPanel.jinit_1(this, jp1); this }

ImageAnalysisResultsJPanel.jvm_initComponents_0 <- function(this) {
        this$jLabel1 <- JLabel.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$percentMatchingJTextField <- JTextField.jnew_0()
        this$totalPixelsJTextField <- JTextField.jnew_0()
        this$matchingPixelsJTextField <- JTextField.jnew_0()
        this$jComboBox1 <- JComboBox.jnew_0()
        this$jLabel4 <- JLabel.jnew_0()
        this$jLabel5 <- JLabel.jnew_0()
        this$jLabel6 <- JLabel.jnew_0()
        this$jLabel7 <- JLabel.jnew_0()
        this$avgRedJTextField <- JTextField.jnew_0()
        this$avgGreenJTextField <- JTextField.jnew_0()
        this$avgBlueJTextField <- JTextField.jnew_0()
        this$minGreenJTextField <- JTextField.jnew_0()
        this$jLabel8 <- JLabel.jnew_0()
        this$jLabel9 <- JLabel.jnew_0()
        this$jLabel10 <- JLabel.jnew_0()
        this$minRedJTextField <- JTextField.jnew_0()
        this$minBlueJTextField <- JTextField.jnew_0()
        this$jLabel11 <- JLabel.jnew_0()
        this$jLabel12 <- JLabel.jnew_0()
        this$jLabel13 <- JLabel.jnew_0()
        this$maxRedJTextField <- JTextField.jnew_0()
        this$maxGreenJTextField <- JTextField.jnew_0()
        this$maxBlueJTextField <- JTextField.jnew_0()
        JR.send(this$jLabel1, "jm_setText_1", "Matching Pixels:")
        JR.send(this$jLabel2, "jm_setText_1", "Total Pixels:")
        JR.send(this$jLabel3, "jm_setText_1", "Percent Matching:")
        JR.send(this$percentMatchingJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$totalPixelsJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$matchingPixelsJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$jComboBox1, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))))
        JR.send(this$jComboBox1, "jm_setEnabled_1", FALSE)
        JR.send(this$jLabel4, "jm_setText_1", "Image:")
        JR.send(this$jLabel5, "jm_setText_1", "Average Red:")
        JR.send(this$jLabel6, "jm_setText_1", "Average Green:")
        JR.send(this$jLabel7, "jm_setText_1", "Average Blue:")
        JR.send(this$avgRedJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$avgGreenJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$avgBlueJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$minGreenJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$jLabel8, "jm_setText_1", "Min Red:")
        JR.send(this$jLabel9, "jm_setText_1", "Min Green:")
        JR.send(this$jLabel10, "jm_setText_1", "Min Blue:")
        JR.send(this$minRedJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$minBlueJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$jLabel11, "jm_setText_1", "Max Red:")
        JR.send(this$jLabel12, "jm_setText_1", "Max Green:")
        JR.send(this$jLabel13, "jm_setText_1", "Max Blue:")
        JR.send(this$maxRedJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$maxGreenJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$maxBlueJTextField, "jm_setEditable_1", FALSE)
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel3), "jm_addComponent_1", this$jLabel2), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$jLabel5), "jm_addComponent_1", this$jLabel6), "jm_addComponent_1", this$jLabel7), "jm_addComponent_1", this$jLabel4)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$jComboBox1, GroupLayout.jstatic_PREFERRED_SIZE(), 81, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$avgBlueJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$avgGreenJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$avgRedJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$totalPixelsJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$percentMatchingJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$matchingPixelsJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 81, Short.jstatic_MAX_VALUE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel12), "jm_addComponent_1", this$jLabel13), "jm_addComponent_1", this$jLabel8), "jm_addComponent_1", this$jLabel9), "jm_addComponent_1", this$jLabel10), "jm_addComponent_1", this$jLabel11)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$minRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$maxGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$minGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$minBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$maxRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$maxBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addContainerGap_2", 18, Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel4), "jm_addComponent_4", this$jComboBox1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_4", this$matchingPixelsJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel8), "jm_addComponent_4", this$minRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel2), "jm_addComponent_4", this$totalPixelsJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel9), "jm_addComponent_4", this$minGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel3), "jm_addComponent_4", this$percentMatchingJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel10), "jm_addComponent_4", this$minBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel5), "jm_addComponent_4", this$avgRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel11), "jm_addComponent_4", this$maxRedJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel6), "jm_addComponent_4", this$avgGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$maxGreenJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel12)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel7), "jm_addComponent_4", this$avgBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel13), "jm_addComponent_4", this$maxBlueJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))))
}
JR.defineMethod(ImageAnalysisResultsJPanel.jclass, "jm_initComponents_0", ImageAnalysisResultsJPanel.jvm_initComponents_0)

ImageAnalysisResultsJPanel.jvm_updateImageColorRangeResults_1 <- function(this, imageAnalysisResults) {
        imageColorRangeResults <- JR.send(imageAnalysisResults, "jm_getImageColorRangeResults_0")
        JR.send(this$matchingPixelsJTextField, "jm_setText_1", JR.toString(JR.send(imageColorRangeResults, "jm_getMatchingPixelsChecked_0")))
        JR.send(this$totalPixelsJTextField, "jm_setText_1", JR.toString(JR.send(imageColorRangeResults, "jm_getTotalPixelsChecked_0")))
        JR.send(this$percentMatchingJTextField, "jm_setText_1", JR.toString(JR.send(imageColorRangeResults, "jm_getPercent_0")))
        imageColorResults <- JR.send(imageAnalysisResults, "jm_getImageColorResults_0")
        JR.send(this$avgRedJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorAverage_0"), "jm_getAvgRed_0")))
        JR.send(this$avgGreenJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorAverage_0"), "jm_getAvgGreen_0")))
        JR.send(this$avgBlueJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorAverage_0"), "jm_getAvgBlue_0")))
        JR.send(this$minRedJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinRed_0")))
        JR.send(this$minGreenJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinGreen_0")))
        JR.send(this$minBlueJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinBlue_0")))
        JR.send(this$maxRedJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxRed_0")))
        JR.send(this$maxGreenJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxGreen_0")))
        JR.send(this$maxBlueJTextField, "jm_setText_1", JR.toString(JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxBlue_0")))
}
JR.defineMethod(ImageAnalysisResultsJPanel.jclass, "jm_updateImageColorRangeResults_1", ImageAnalysisResultsJPanel.jvm_updateImageColorRangeResults_1)



