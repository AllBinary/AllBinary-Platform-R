# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image

AnimationFactoryInitializationVisitor.jclass <- JR.newClass("AnimationFactoryInitializationVisitor", function() JObject.jclass, function() list(),
    list(width = 0, height = 0, dx = 0, dy = 0, originalDx = 0, originalDy = 0), FALSE)
AnimationFactoryInitializationVisitor.jclinitDone <- FALSE
AnimationFactoryInitializationVisitor.jclinit <- function() {
    if (!AnimationFactoryInitializationVisitor.jclinitDone) {
        AnimationFactoryInitializationVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnimationFactoryInitializationVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
AnimationFactoryInitializationVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationFactoryInitializationVisitor.jfields(this)
    invisible(this)
}
AnimationFactoryInitializationVisitor.jnew_0 <- function() { this <- JR.newObject(AnimationFactoryInitializationVisitor.jclass); AnimationFactoryInitializationVisitor.jinit_0(this); this }

AnimationFactoryInitializationVisitor.jvm_visit_0 <- function(this) {
}
JR.defineMethod(AnimationFactoryInitializationVisitor.jclass, "jm_visit_0", AnimationFactoryInitializationVisitor.jvm_visit_0)

AnimationFactoryInitializationVisitor.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(PositionStrings.jm_getInstance_0(), "DX_LABEL")), "jm_appendfloat_1", this$dx)
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(PositionStrings.jm_getInstance_0(), "DY_LABEL")), "jm_appendfloat_1", this$dy)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", this$width)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", this$height)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AnimationFactoryInitializationVisitor.jclass, "jm_toString_0", AnimationFactoryInitializationVisitor.jvm_toString_0)



