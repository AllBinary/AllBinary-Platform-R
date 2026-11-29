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
# package tags.generic

GenericViewTag.jclass <- JR.newClass("GenericViewTag", function() TransformTag.jclass, function() list(),
    list(logUtil = NULL, output = NULL, file = NULL), FALSE)
GenericViewTag.jclinitDone <- FALSE
GenericViewTag.jclinit <- function() {
    if (!GenericViewTag.jclinitDone) {
        GenericViewTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericViewTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericViewTag.jinit_0 <- function(this) {
    TransformTag.jinit_0(this)
    GenericViewTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
GenericViewTag.jnew_0 <- function() { this <- JR.newObject(GenericViewTag.jclass); GenericViewTag.jinit_0(this); this }

GenericViewTag.jvm_setOutput_1 <- function(this, value) {
        this$output <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(InputOutputTypeData.jm_getInstance_0(), "NAME"), this$output)
}
JR.defineMethod(GenericViewTag.jclass, "jm_setOutput_1", GenericViewTag.jvm_setOutput_1)

GenericViewTag.jvm_setFile_1 <- function(this, value) {
        this$file <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(InputOutputTypeData.jm_getInstance_0(), "FILE"), this$file)
}
JR.defineMethod(GenericViewTag.jclass, "jm_setFile_1", GenericViewTag.jvm_setFile_1)



