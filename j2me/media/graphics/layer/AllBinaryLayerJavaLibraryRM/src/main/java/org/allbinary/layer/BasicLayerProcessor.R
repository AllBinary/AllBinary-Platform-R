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
# package org.allbinary.layer

BasicLayerProcessor.jclass <- JR.newClass("BasicLayerProcessor", function() JObject.jclass, function() list(),
    list(logUtil = NULL, list = NULL), FALSE)
BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR <- NULL
BasicLayerProcessor.jclinitDone <- FALSE
BasicLayerProcessor.jclinit <- function() {
    if (!BasicLayerProcessor.jclinitDone) {
        BasicLayerProcessor.jclinitDone <<- TRUE
        BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR <<- BasicLayerProcessor.jnew_0()
    }
    invisible(NULL)
}
BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR <- function() { BasicLayerProcessor.jclinit(); BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR }
BasicLayerProcessor.jsetstatic_NULL_LAYER_PROCESSOR <- function(jvalue) { BasicLayerProcessor.jclinit(); BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR <<- jvalue; invisible(jvalue) }

BasicLayerProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

BasicLayerProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicLayerProcessor.jfields(this)
    invisible(this)
}
BasicLayerProcessor.jnew_0 <- function() { this <- JR.newObject(BasicLayerProcessor.jclass); BasicLayerProcessor.jinit_0(this); this }

BasicLayerProcessor.jvm_add_1 <- function(this, layerInterface) {
        if (!JR.send(this$list, "jm_contains_1", layerInterface)) {
            JR.send(this$list, "jm_add_1", layerInterface)
        }
}
JR.defineMethod(BasicLayerProcessor.jclass, "jm_add_1", BasicLayerProcessor.jvm_add_1)

BasicLayerProcessor.jvm_process_1 <- function(this, allBinaryLayerManager) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(BasicLayerProcessor.jclass, "jm_process_1", BasicLayerProcessor.jvm_process_1)

BasicLayerProcessor.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(BasicLayerProcessor.jclass, "jm_getList_0", BasicLayerProcessor.jvm_getList_0)



