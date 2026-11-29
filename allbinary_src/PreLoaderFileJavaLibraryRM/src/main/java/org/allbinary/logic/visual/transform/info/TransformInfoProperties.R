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
# package org.allbinary.logic.visual.transform.info

TransformInfoProperties.jclass <- JR.newClass("TransformInfoProperties", function() JObject.jclass, function() list(),
    list(name = NULL, label = NULL, description = NULL, objectFileName = NULL, objectConfigFileName = NULL, templateFileName = NULL), FALSE)
TransformInfoProperties.jclinitDone <- FALSE
TransformInfoProperties.jclinit <- function() {
    if (!TransformInfoProperties.jclinitDone) {
        TransformInfoProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformInfoProperties.jinit_6 <- function(this, name, label, description, objectFileName, objectConfigFileName, templateFileName) {
    JObject.jinit_0(this)
    TransformInfoProperties.jfields(this)
        this$name <- name
        this$label <- label
        this$description <- description
        this$objectFileName <- objectFileName
        this$templateFileName <- templateFileName
        this$objectConfigFileName <- objectConfigFileName
    invisible(this)
}
TransformInfoProperties.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(TransformInfoProperties.jclass); TransformInfoProperties.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

TransformInfoProperties.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_setName_1", TransformInfoProperties.jvm_setName_1)

TransformInfoProperties.jvm_setDescription_1 <- function(this, value) {
        this$description <- value
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_setDescription_1", TransformInfoProperties.jvm_setDescription_1)

TransformInfoProperties.jvm_setViewFile_1 <- function(this, value) {
        this$objectFileName <- value
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_setViewFile_1", TransformInfoProperties.jvm_setViewFile_1)

TransformInfoProperties.jvm_setTemplateFile_1 <- function(this, value) {
        this$templateFileName <- value
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_setTemplateFile_1", TransformInfoProperties.jvm_setTemplateFile_1)

TransformInfoProperties.jvm_setObjectConfigFile_1 <- function(this, value) {
        this$objectConfigFileName <- value
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_setObjectConfigFile_1", TransformInfoProperties.jvm_setObjectConfigFile_1)

TransformInfoProperties.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getName_0", TransformInfoProperties.jvm_getName_0)

TransformInfoProperties.jvm_getLabel_0 <- function(this) {
        return(this$label)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getLabel_0", TransformInfoProperties.jvm_getLabel_0)

TransformInfoProperties.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getDescription_0", TransformInfoProperties.jvm_getDescription_0)

TransformInfoProperties.jvm_getViewFile_0 <- function(this) {
        return(this$objectFileName)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getViewFile_0", TransformInfoProperties.jvm_getViewFile_0)

TransformInfoProperties.jvm_getTemplateFile_0 <- function(this) {
        return(this$templateFileName)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getTemplateFile_0", TransformInfoProperties.jvm_getTemplateFile_0)

TransformInfoProperties.jvm_getObjectConfigFile_0 <- function(this) {
        return(this$objectConfigFileName)
}
JR.defineMethod(TransformInfoProperties.jclass, "jm_getObjectConfigFile_0", TransformInfoProperties.jvm_getObjectConfigFile_0)



