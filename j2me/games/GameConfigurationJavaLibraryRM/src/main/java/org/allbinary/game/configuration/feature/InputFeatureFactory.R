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
# package org.allbinary.game.configuration.feature

InputFeatureFactory.jclass <- JR.newClass("InputFeatureFactory", function() JObject.jclass, function() list(),
    list(REMOVE_DUPLICATE_KEY_PRESSES = NULL, INPUT_MAPPING = NULL, MULTI_KEY_PRESS = NULL, SINGLE_KEY_REPEAT_PRESS = NULL, SINGLE_KEY_PRESS = NULL), FALSE)
InputFeatureFactory.jcell_instance <- NULL
InputFeatureFactory.jclinitDone <- FALSE
InputFeatureFactory.jclinit <- function() {
    if (!InputFeatureFactory.jclinitDone) {
        InputFeatureFactory.jclinitDone <<- TRUE
        InputFeatureFactory.jcell_instance <<- InputFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
InputFeatureFactory.jstatic_instance <- function() { InputFeatureFactory.jclinit(); InputFeatureFactory.jcell_instance }
InputFeatureFactory.jsetstatic_instance <- function(jvalue) { InputFeatureFactory.jclinit(); InputFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InputFeatureFactory.jfields <- function(this) {
    this$REMOVE_DUPLICATE_KEY_PRESSES <- InputFeature.jnew_1("Remove Duplicate Key Presses")
    this$INPUT_MAPPING <- InputFeature.jnew_1("Input Mapping")
    this$MULTI_KEY_PRESS <- InputFeature.jnew_1("Multi Key Press")
    this$SINGLE_KEY_REPEAT_PRESS <- InputFeature.jnew_1("Single Key Repeat Press")
    this$SINGLE_KEY_PRESS <- InputFeature.jnew_1("Single Key Press")
    invisible(NULL)
}

InputFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputFeatureFactory.jfields(this)
    invisible(this)
}
InputFeatureFactory.jnew_0 <- function() { this <- JR.newObject(InputFeatureFactory.jclass); InputFeatureFactory.jinit_0(this); this }

InputFeatureFactory.jm_getInstance_0 <- function() {
        return(InputFeatureFactory.jstatic_instance())
}

InputFeatureFactory.jvm_isSingleKeyProcessing_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", this$SINGLE_KEY_REPEAT_PRESS) || JR.send(features, "jm_isFeature_1", this$SINGLE_KEY_PRESS)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(InputFeatureFactory.jclass, "jm_isSingleKeyProcessing_0", InputFeatureFactory.jvm_isSingleKeyProcessing_0)



