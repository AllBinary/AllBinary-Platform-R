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
# package org.allbinary.gui.swing.workers

JListSwingWorker.jclass <- JR.newClass("JListSwingWorker", function() SwingWorker.jclass, function() list(),
    list(jList = NULL, listModel = NULL), FALSE)
JListSwingWorker.jclinitDone <- FALSE
JListSwingWorker.jclinit <- function() {
    if (!JListSwingWorker.jclinitDone) {
        JListSwingWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JListSwingWorker.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

JListSwingWorker.jinit_2 <- function(this, jList, listModel) {
    SwingWorker.jinit_0(this)
    JListSwingWorker.jfields(this)
        JR.send(this, "jm_setJList_1", jList)
        JR.send(this, "jm_setListModel_1", listModel)
    invisible(this)
}
JListSwingWorker.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(JListSwingWorker.jclass); JListSwingWorker.jinit_2(this, jp1, jp2); this }

JListSwingWorker.jvm_doInBackground_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(JListSwingWorker.jclass, "jm_doInBackground_0", JListSwingWorker.jvm_doInBackground_0)

JListSwingWorker.jvm_done_0 <- function(this) {
        JR.send(JR.send(this, "jm_getJList_0"), "jm_setModel_1", JR.send(this, "jm_getListModel_0"))
}
JR.defineMethod(JListSwingWorker.jclass, "jm_done_0", JListSwingWorker.jvm_done_0)

JListSwingWorker.jvm_getJList_0 <- function(this) {
        return(this$jList)
}
JR.defineMethod(JListSwingWorker.jclass, "jm_getJList_0", JListSwingWorker.jvm_getJList_0)

JListSwingWorker.jvm_setJList_1 <- function(this, jList) {
        this$jList <- jList
}
JR.defineMethod(JListSwingWorker.jclass, "jm_setJList_1", JListSwingWorker.jvm_setJList_1)

JListSwingWorker.jvm_getListModel_0 <- function(this) {
        return(this$listModel)
}
JR.defineMethod(JListSwingWorker.jclass, "jm_getListModel_0", JListSwingWorker.jvm_getListModel_0)

JListSwingWorker.jvm_setListModel_1 <- function(this, listModel) {
        this$listModel <- listModel
}
JR.defineMethod(JListSwingWorker.jclass, "jm_setListModel_1", JListSwingWorker.jvm_setListModel_1)



