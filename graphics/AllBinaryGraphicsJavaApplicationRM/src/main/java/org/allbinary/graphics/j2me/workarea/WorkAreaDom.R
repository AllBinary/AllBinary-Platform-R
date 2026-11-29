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

WorkAreaDom.jclass <- JR.newClass("WorkAreaDom", function() JObject.jclass, function() list(),
    list(name = NULL, canvasNodeList = NULL), FALSE)
WorkAreaDom.jcell_WORKAREA <- NULL
WorkAreaDom.jcell_NAME <- NULL
WorkAreaDom.jcell_FRAMES <- NULL
WorkAreaDom.jclinitDone <- FALSE
WorkAreaDom.jclinit <- function() {
    if (!WorkAreaDom.jclinitDone) {
        WorkAreaDom.jclinitDone <<- TRUE
        WorkAreaDom.jcell_WORKAREA <<- "workArea"
        WorkAreaDom.jcell_NAME <<- "name"
        WorkAreaDom.jcell_FRAMES <<- "frames"
    }
    invisible(NULL)
}
WorkAreaDom.jstatic_WORKAREA <- function() { WorkAreaDom.jclinit(); WorkAreaDom.jcell_WORKAREA }
WorkAreaDom.jsetstatic_WORKAREA <- function(jvalue) { WorkAreaDom.jclinit(); WorkAreaDom.jcell_WORKAREA <<- jvalue; invisible(jvalue) }
WorkAreaDom.jstatic_NAME <- function() { WorkAreaDom.jclinit(); WorkAreaDom.jcell_NAME }
WorkAreaDom.jsetstatic_NAME <- function(jvalue) { WorkAreaDom.jclinit(); WorkAreaDom.jcell_NAME <<- jvalue; invisible(jvalue) }
WorkAreaDom.jstatic_FRAMES <- function() { WorkAreaDom.jclinit(); WorkAreaDom.jcell_FRAMES }
WorkAreaDom.jsetstatic_FRAMES <- function(jvalue) { WorkAreaDom.jclinit(); WorkAreaDom.jcell_FRAMES <<- jvalue; invisible(jvalue) }

WorkAreaDom.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

WorkAreaDom.jinit_1 <- function(this, document) {
    JObject.jinit_0(this)
    WorkAreaDom.jfields(this)
        workAreaNodeList <- JR.send(document, "jm_getElementsByTagName_1", WorkAreaDom.jstatic_WORKAREA())
        if (!is.null(workAreaNodeList)) {
            numberOfworkAreas <- JR.send(workAreaNodeList, "jm_getLength_0")
            if (numberOfworkAreas == 1) {
                numberOfNodes <- JR.send(workAreaNodeList, "jm_getLength_0")
                nameNode <- JR.send(DomHelper.jm_getInstance_0(), "jm_searchNodeList_2", WorkAreaDom.jstatic_NAME(), JR.send(JR.send(workAreaNodeList, "jm_item_1", 0), "jm_getChildNodes_0"))
                nameTextNode <- JR.send(nameNode, "jm_getFirstChild_0")
                this$name <- JR.send(nameTextNode, "jm_getNodeValue_0")
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Wrong Number of WorkAreas: ", JR.str(numberOfworkAreas))))
            }
            this$canvasNodeList <- JR.send(DomHelper.jm_getInstance_0(), "jm_getChildrenWithoutTextNodes_2", WorkAreaDom.jstatic_FRAMES(), JR.send(JR.send(workAreaNodeList, "jm_item_1", 0), "jm_getChildNodes_0"))
        } else {
            JR.throw(Exception.jnew_1("workArea Node Not Found"))
        }
    invisible(this)
}
WorkAreaDom.jnew_1 <- function(jp1) { this <- JR.newObject(WorkAreaDom.jclass); WorkAreaDom.jinit_1(this, jp1); this }

WorkAreaDom.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(WorkAreaDom.jclass, "jm_getName_0", WorkAreaDom.jvm_getName_0)

WorkAreaDom.jvm_getCanvasNodes_0 <- function(this) {
        return(this$canvasNodeList)
}
JR.defineMethod(WorkAreaDom.jclass, "jm_getCanvasNodes_0", WorkAreaDom.jvm_getCanvasNodes_0)



