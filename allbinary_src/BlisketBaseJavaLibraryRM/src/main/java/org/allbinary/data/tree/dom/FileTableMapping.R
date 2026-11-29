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
# package org.allbinary.data.tree.dom

FileTableMapping.jclass <- JR.newClass("FileTableMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(file = NULL), FALSE)
FileTableMapping.jclinitDone <- FALSE
FileTableMapping.jclinit <- function() {
    if (!FileTableMapping.jclinitDone) {
        FileTableMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileTableMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FileTableMapping.jinit_1 <- function(this, file) {
    JObject.jinit_0(this)
    FileTableMapping.jfields(this)
        this$file <- file
    invisible(this)
}
FileTableMapping.jnew_1 <- function(jp1) { this <- JR.newObject(FileTableMapping.jclass); FileTableMapping.jinit_1(this, jp1); this }

FileTableMapping.jvm_getKey_0 <- function(this) {
        return(JR.send(this$file, "jm_getPath_0"))
}
JR.defineMethod(FileTableMapping.jclass, "jm_getKey_0", FileTableMapping.jvm_getKey_0)

FileTableMapping.jvm_toVector_0 <- function(this) {
        filePropertyVector <- BasicArrayListD.jnew_0()
        JR.send(filePropertyVector, "jm_add_1", JR.send(this$file, "jm_getAbsolutePath_0"))
        JR.send(filePropertyVector, "jm_add_1", JR.send(this$file, "jm_getCanonicalPath_0"))
        JR.send(filePropertyVector, "jm_add_1", JR.send(this$file, "jm_getName_0"))
        JR.send(filePropertyVector, "jm_add_1", JR.send(this$file, "jm_getParent_0"))
        JR.send(filePropertyVector, "jm_add_1", JR.send(this$file, "jm_getPath_0"))
        return(filePropertyVector)
}
JR.defineMethod(FileTableMapping.jclass, "jm_toVector_0", FileTableMapping.jvm_toVector_0)

FileTableMapping.jvm_toHashMap_0 <- function(this) {
        filePropertyHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        pathData <- AbPathData.jm_getInstance_0()
        pathUtil <- PathUtil.jm_getInstance_0()
        rootFileName <- JR.send(pathData, "jm_getNameFromPath_1", JR.send(pathUtil, "jm_getWithoutExtension_1", JR.send(this$file, "jm_getPath_0")))
        fileData <- FileData.jm_getInstance_0()
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ROOT_NAME"), rootFileName)
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ISFILE"), JR.toString(Boolean.jm_valueOf_1(JR.send(this$file, "jm_isFile_0"))))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ISDIRECTORY"), JR.toString(Boolean.jm_valueOf_1(JR.send(this$file, "jm_isDirectory_0"))))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ISHIDDEN"), JR.toString(Boolean.jm_valueOf_1(JR.send(this$file, "jm_isHidden_0"))))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ISABSOLUTE"), JR.toString(Boolean.jm_valueOf_1(JR.send(this$file, "jm_isAbsolute_0"))))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "ABSOLUTE_PATH"), JR.send(this$file, "jm_getAbsolutePath_0"))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "CANONICAL_PATH"), JR.send(this$file, "jm_getCanonicalPath_0"))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "NAME"), JR.send(this$file, "jm_getName_0"))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "PARENT"), JR.send(this$file, "jm_getParent_0"))
        JR.send(filePropertyHashMap, "jm_put_2", JR.get(fileData, "PATH"), JR.send(this$file, "jm_getPath_0"))
        return(filePropertyHashMap)
}
JR.defineMethod(FileTableMapping.jclass, "jm_toHashMap_0", FileTableMapping.jvm_toHashMap_0)



