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

LayerManagerLogging.jclass <- JR.newClass("LayerManagerLogging", function() LayerManagerLoggingBase.jclass, function() list(),
    list(logUtil = NULL, stringBuilder = NULL, APPEND = NULL, APPEND_ = NULL, j_AT_ = NULL, ATTEMPT_REMOVE_ = NULL, REMOVE_ = NULL, REMOVE = NULL, DID_NOT_REMOVE = NULL, CLEAR = NULL), FALSE)
LayerManagerLogging.jcell_instance <- NULL
LayerManagerLogging.jcell_removeFailed <- FALSE
LayerManagerLogging.jclinitDone <- FALSE
LayerManagerLogging.jclinit <- function() {
    if (!LayerManagerLogging.jclinitDone) {
        LayerManagerLogging.jclinitDone <<- TRUE
        LayerManagerLogging.jcell_instance <<- LayerManagerLogging.jnew_0()
        LayerManagerLogging.jcell_removeFailed <<- FALSE
    }
    invisible(NULL)
}
LayerManagerLogging.jstatic_instance <- function() { LayerManagerLogging.jclinit(); LayerManagerLogging.jcell_instance }
LayerManagerLogging.jsetstatic_instance <- function(jvalue) { LayerManagerLogging.jclinit(); LayerManagerLogging.jcell_instance <<- jvalue; invisible(jvalue) }
LayerManagerLogging.jstatic_removeFailed <- function() { LayerManagerLogging.jclinit(); LayerManagerLogging.jcell_removeFailed }
LayerManagerLogging.jsetstatic_removeFailed <- function(jvalue) { LayerManagerLogging.jclinit(); LayerManagerLogging.jcell_removeFailed <<- jvalue; invisible(jvalue) }

LayerManagerLogging.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringBuilder <- StringMaker.jnew_0()
    this$APPEND <- "append"
    this$APPEND_ <- " append: "
    this$j_AT_ <- " at: "
    this$ATTEMPT_REMOVE_ <- " Remove Attempt: "
    this$REMOVE_ <- " Remove: "
    this$REMOVE <- "remove"
    this$DID_NOT_REMOVE <- " Did not remove: "
    this$CLEAR <- " Clear List"
    invisible(NULL)
}
LayerManagerLogging.jinit_0 <- function(this) {
    LayerManagerLoggingBase.jinit_0(this)
    LayerManagerLogging.jfields(this)
    invisible(this)
}
LayerManagerLogging.jnew_0 <- function() { this <- JR.newObject(LayerManagerLogging.jclass); LayerManagerLogging.jinit_0(this); this }

LayerManagerLogging.jm_getInstance_0 <- function() {
        return(LayerManagerLogging.jstatic_instance())
}

LayerManagerLogging.jvm_append_1 <- function(this, layerInterface) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$APPEND_), "jm_append_1", JR.send(layerInterface, "jm_getName_0"))), this, this$APPEND)
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_append_1", LayerManagerLogging.jvm_append_1)

LayerManagerLogging.jvm_appendAt_2 <- function(this, layerInterface, index) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$APPEND_), "jm_append_1", JR.send(layerInterface, "jm_getName_0")), "jm_append_1", this$j_AT_), "jm_appendint_1", index)), this, this$APPEND)
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_appendAt_2", LayerManagerLogging.jvm_appendAt_2)

LayerManagerLogging.jvm_remove_1 <- function(this, layerInterface) {
        if (is.null(layerInterface)) {
            JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$ATTEMPT_REMOVE_), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", layerInterface))), this, this$REMOVE)
        } else {
            JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$ATTEMPT_REMOVE_), "jm_append_1", JR.send(layerInterface, "jm_getName_0"))), this, this$REMOVE)
        }
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_remove_1", LayerManagerLogging.jvm_remove_1)

LayerManagerLogging.jvm_removeResult_3 <- function(this, layerManager, layerInterface, result) {
        if (is.null(layerInterface)) {
            JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$REMOVE_), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", layerInterface))), this, this$REMOVE)
        } else if (result) {
            if (LayerManagerLogging.jstatic_removeFailed()) {
                JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$REMOVE_), "jm_append_1", JR.send(layerInterface, "jm_getName_0"))), this, this$REMOVE)
            }
        } else {
            JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$DID_NOT_REMOVE), "jm_append_1", JR.send(layerInterface, "jm_getName_0"))), this, this$REMOVE)
            LayerManagerLogging.jsetstatic_removeFailed(TRUE)
        }
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_removeResult_3", LayerManagerLogging.jvm_removeResult_3)

LayerManagerLogging.jvm_log_1 <- function(this, layerManager) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        size <- JR.send(layerManager, "jm_getSize_0")
        commonSeps <- CommonSeps.jm_getInstance_0()
        JR.send(JR.send(this$stringBuilder, "jm_append_1", Integer.jm_toHexString_1(JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", layerManager))), "jm_append_1", JR.get(commonSeps, "COLON_SEP"))
        JR.send(JR.send(this$stringBuilder, "jm_appendint_1", size), "jm_append_1", JR.get(commonSeps, "COLON_SEP"))
        allBinaryLayer <- NULL
        {
            index <- 0
            while (index < size) {
            allBinaryLayer <- (JR.send(layerManager, "jm_getLayerAt_1", index))
            JR.send(JR.send(this$stringBuilder, "jm_append_1", JR.send(allBinaryLayer, "jm_getName_0")), "jm_append_1", JR.get(commonSeps, "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(this$stringBuilder), this, this$REMOVE)
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_log_1", LayerManagerLogging.jvm_log_1)

LayerManagerLogging.jvm_clear_0 <- function(this) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(this$stringBuilder, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this)), "jm_append_1", this$CLEAR)), this, this$CLEAR)
}
JR.defineMethod(LayerManagerLogging.jclass, "jm_clear_0", LayerManagerLogging.jvm_clear_0)



