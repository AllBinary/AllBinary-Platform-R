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

ToolFactory.jclass <- JR.newClass("ToolFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, selectedTool = NULL, tool = NULL, SELECTED_LABEL = NULL), FALSE)
ToolFactory.jcell_instance <- NULL
ToolFactory.jclinitDone <- FALSE
ToolFactory.jclinit <- function() {
    if (!ToolFactory.jclinitDone) {
        ToolFactory.jclinitDone <<- TRUE
        ToolFactory.jcell_instance <<- ToolFactory.jnew_0()
    }
    invisible(NULL)
}
ToolFactory.jstatic_instance <- function() { ToolFactory.jclinit(); ToolFactory.jcell_instance }
ToolFactory.jsetstatic_instance <- function(jvalue) { ToolFactory.jclinit(); ToolFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ToolFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$selectedTool <- NULL
    this$tool <- NULL
    this$SELECTED_LABEL <- "Selected: "
    invisible(NULL)
}
ToolFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ToolFactory.jfields(this)
    invisible(this)
}
ToolFactory.jnew_0 <- function() { this <- JR.newObject(ToolFactory.jclass); ToolFactory.jinit_0(this); this }

ToolFactory.jm_getInstance_0 <- function() {
        return(ToolFactory.jstatic_instance())
}

ToolFactory.jvm_setSelectedTool_1 <- function(this, tool) {
        jcaught1 <- tryCatch({
            JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", JR.concat(JR.str(this$SELECTED_LABEL), JR.str(tool)))
            this$tool <- tool
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setSelectionTool", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ToolFactory.jclass, "jm_setSelectedTool_1", ToolFactory.jvm_setSelectedTool_1)

ToolFactory.jvm_getSelectedToolFactory_0 <- function(this) {
        JR.send(StatusFactory.jm_getInstance_0(), "jm_setStatus_1", JR.concat("Tool In Use: ", JR.str(this$tool)))
        if (!is.null(this$tool)) {
            this$selectedTool <- JR.send(GraphicItemFactory.jm_getInstance_0(), "jm_getInstance_1", this$tool)
            JR.send(this$logUtil, "jm_putF_3", JR.concat("New Tool: ", JR.str(this$selectedTool)), this, "getSelectedToolFactory")
            return(this$selectedTool)
        } else {
            return(NULL)
        }
}
JR.defineMethod(ToolFactory.jclass, "jm_getSelectedToolFactory_0", ToolFactory.jvm_getSelectedToolFactory_0)



