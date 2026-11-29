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
# package org.allbinary.logic.control.workflow

WorkFlowData.jclass <- JR.newClass("WorkFlowData", function() JObject.jclass, function() list(),
    list(WORKFLOWS = NULL, WORKFLOW = NULL, NAME = NULL, DATA = NULL), FALSE)
WorkFlowData.jcell_instance <- NULL
WorkFlowData.jclinitDone <- FALSE
WorkFlowData.jclinit <- function() {
    if (!WorkFlowData.jclinitDone) {
        WorkFlowData.jclinitDone <<- TRUE
        WorkFlowData.jcell_instance <<- WorkFlowData.jnew_0()
    }
    invisible(NULL)
}
WorkFlowData.jstatic_instance <- function() { WorkFlowData.jclinit(); WorkFlowData.jcell_instance }
WorkFlowData.jsetstatic_instance <- function(jvalue) { WorkFlowData.jclinit(); WorkFlowData.jcell_instance <<- jvalue; invisible(jvalue) }

WorkFlowData.jfields <- function(this) {
    this$WORKFLOWS <- "WORKFLOWS"
    this$WORKFLOW <- "WORKFLOW"
    this$NAME <- "WORKFLOW_NAME"
    this$DATA <- "WORKFLOW_DATA"
    invisible(NULL)
}

WorkFlowData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WorkFlowData.jfields(this)
    invisible(this)
}
WorkFlowData.jnew_0 <- function() { this <- JR.newObject(WorkFlowData.jclass); WorkFlowData.jinit_0(this); this }

WorkFlowData.jm_getInstance_0 <- function() {
        return(WorkFlowData.jstatic_instance())
}



