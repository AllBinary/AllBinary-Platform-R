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
# package org.allbinary.image

ChoiceGroupImageUtil.jclass <- JR.newClass("ChoiceGroupImageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ChoiceGroupImageUtil.jcell_instance <- NULL
ChoiceGroupImageUtil.jclinitDone <- FALSE
ChoiceGroupImageUtil.jclinit <- function() {
    if (!ChoiceGroupImageUtil.jclinitDone) {
        ChoiceGroupImageUtil.jclinitDone <<- TRUE
        ChoiceGroupImageUtil.jcell_instance <<- ChoiceGroupImageUtil.jnew_0()
    }
    invisible(NULL)
}
ChoiceGroupImageUtil.jstatic_instance <- function() { ChoiceGroupImageUtil.jclinit(); ChoiceGroupImageUtil.jcell_instance }
ChoiceGroupImageUtil.jsetstatic_instance <- function(jvalue) { ChoiceGroupImageUtil.jclinit(); ChoiceGroupImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ChoiceGroupImageUtil.jfields <- function(this) {
    invisible(NULL)
}
ChoiceGroupImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ChoiceGroupImageUtil.jfields(this)
    invisible(this)
}
ChoiceGroupImageUtil.jnew_0 <- function() { this <- JR.newObject(ChoiceGroupImageUtil.jclass); ChoiceGroupImageUtil.jinit_0(this); this }

ChoiceGroupImageUtil.jm_getInstance_0 <- function() {
        return(ChoiceGroupImageUtil.jstatic_instance())
}

ChoiceGroupImageUtil.jvm_init_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        choiceGroupFactory <- ChoiceGroupImageFactory.jm_getInstance_0()
        imageArray <- JR.send(choiceGroupFactory, "jm_getImageArray_0")
        if (JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
            size <- JR.alength(imageArray)
            {
                index <- 0
                while (index < size) {
                JR.aset(imageArray, index, JR.send(preResourceImageUtil, "jm_encapsulate_1", JR.aget(imageArray, index)))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(choiceGroupFactory, "jm_init_1", imageArray)
        }
}
JR.defineMethod(ChoiceGroupImageUtil.jclass, "jm_init_0", ChoiceGroupImageUtil.jvm_init_0)

ChoiceGroupImageUtil.jvm_update_1 <- function(this, jp1) {
}
JR.defineMethod(ChoiceGroupImageUtil.jclass, "jm_update_1", ChoiceGroupImageUtil.jvm_update_1)



