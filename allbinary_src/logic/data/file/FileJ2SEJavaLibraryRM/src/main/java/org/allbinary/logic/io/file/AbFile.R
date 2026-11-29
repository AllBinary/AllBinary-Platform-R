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
# package org.allbinary.logic.io.file

AbFile.jclass <- JR.newClass("AbFile", function() JObject.jclass, function() list(AbFileInterface.jclass),
    list(file = NULL), FALSE)
AbFile.jcell_NULL_FILE <- NULL
AbFile.jclinitDone <- FALSE
AbFile.jclinit <- function() {
    if (!AbFile.jclinitDone) {
        AbFile.jclinitDone <<- TRUE
        AbFile.jcell_NULL_FILE <<- AbFile.jm_createAbFileFromRawPath_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    }
    invisible(NULL)
}
AbFile.jstatic_NULL_FILE <- function() { AbFile.jclinit(); AbFile.jcell_NULL_FILE }
AbFile.jsetstatic_NULL_FILE <- function(jvalue) { AbFile.jclinit(); AbFile.jcell_NULL_FILE <<- jvalue; invisible(jvalue) }

AbFile.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AbFile.jinit_1 <- function(this, file) {
    JObject.jinit_0(this)
    AbFile.jfields(this)
        this$file <- file
    invisible(this)
}
AbFile.jnew_1 <- function(jp1) { this <- JR.newObject(AbFile.jclass); AbFile.jinit_1(this, jp1); this }

AbFile.jm_createAbFileWithChild_2 <- function(file, childPathName) {
        return(AbFile.jnew_1(File.jnew_2(JR.send(file, "jm_getFile_0"), childPathName)))
}

AbFile.jm_createAbFile_1 <- function(filePath) {
        return(AbFile.jnew_1(File.jnew_1(JR.send(AbPath.jnew_2(filePath, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), "jm_toFileSystemString_0"))))
}

AbFile.jm_createAbFilePathAndName_2 <- function(filePath, fileName) {
        return(AbFile.jnew_1(File.jnew_2(JR.send(AbPath.jnew_2(filePath, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), "jm_toFileSystemString_0"), fileName)))
}

AbFile.jm_createAbFileFromAbPath_1 <- function(abPath) {
        return(AbFile.jnew_1(File.jnew_1(JR.send(abPath, "jm_toFileSystemString_0"))))
}

AbFile.jm_createAbFileFromRawPath_1 <- function(filePath) {
        return(AbFile.jnew_1(File.jnew_1(filePath)))
}

AbFile.jvm_getFile_0 <- function(this) {
        return(this$file)
}
JR.defineMethod(AbFile.jclass, "jm_getFile_0", AbFile.jvm_getFile_0)

AbFile.jvm_getName_0 <- function(this) {
        return(JR.send(this$file, "jm_getName_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getName_0", AbFile.jvm_getName_0)

AbFile.jvm_getParent_0 <- function(this) {
        return(JR.send(this$file, "jm_getParent_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getParent_0", AbFile.jvm_getParent_0)

AbFile.jvm_getParentFile_0 <- function(this) {
        return(JR.send(this$file, "jm_getParentFile_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getParentFile_0", AbFile.jvm_getParentFile_0)

AbFile.jvm_getPath_0 <- function(this) {
        return(JR.send(this$file, "jm_getPath_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getPath_0", AbFile.jvm_getPath_0)

AbFile.jvm_isAbsolute_0 <- function(this) {
        return(JR.send(this$file, "jm_isAbsolute_0"))
}
JR.defineMethod(AbFile.jclass, "jm_isAbsolute_0", AbFile.jvm_isAbsolute_0)

AbFile.jvm_getAbsolutePath_0 <- function(this) {
        return(JR.send(this$file, "jm_getAbsolutePath_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getAbsolutePath_0", AbFile.jvm_getAbsolutePath_0)

AbFile.jvm_getAbsoluteFile_0 <- function(this) {
        return(JR.send(this$file, "jm_getAbsoluteFile_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getAbsoluteFile_0", AbFile.jvm_getAbsoluteFile_0)

AbFile.jvm_getCanonicalPath_0 <- function(this) {
        return(JR.send(this$file, "jm_getCanonicalPath_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getCanonicalPath_0", AbFile.jvm_getCanonicalPath_0)

AbFile.jvm_getCanonicalFile_0 <- function(this) {
        return(JR.send(this$file, "jm_getCanonicalFile_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getCanonicalFile_0", AbFile.jvm_getCanonicalFile_0)

AbFile.jvm_toURI_0 <- function(this) {
        return(JR.send(this$file, "jm_toURI_0"))
}
JR.defineMethod(AbFile.jclass, "jm_toURI_0", AbFile.jvm_toURI_0)

AbFile.jvm_canRead_0 <- function(this) {
        return(JR.send(this$file, "jm_canRead_0"))
}
JR.defineMethod(AbFile.jclass, "jm_canRead_0", AbFile.jvm_canRead_0)

AbFile.jvm_canWrite_0 <- function(this) {
        return(JR.send(this$file, "jm_canWrite_0"))
}
JR.defineMethod(AbFile.jclass, "jm_canWrite_0", AbFile.jvm_canWrite_0)

AbFile.jvm_exists_0 <- function(this) {
        return(JR.send(this$file, "jm_exists_0"))
}
JR.defineMethod(AbFile.jclass, "jm_exists_0", AbFile.jvm_exists_0)

AbFile.jvm_isDirectory_0 <- function(this) {
        return(JR.send(this$file, "jm_isDirectory_0"))
}
JR.defineMethod(AbFile.jclass, "jm_isDirectory_0", AbFile.jvm_isDirectory_0)

AbFile.jvm_isFile_0 <- function(this) {
        return(JR.send(this$file, "jm_isFile_0"))
}
JR.defineMethod(AbFile.jclass, "jm_isFile_0", AbFile.jvm_isFile_0)

AbFile.jvm_isHidden_0 <- function(this) {
        return(JR.send(this$file, "jm_isHidden_0"))
}
JR.defineMethod(AbFile.jclass, "jm_isHidden_0", AbFile.jvm_isHidden_0)

AbFile.jvm_lastModified_0 <- function(this) {
        return(JR.send(this$file, "jm_lastModified_0"))
}
JR.defineMethod(AbFile.jclass, "jm_lastModified_0", AbFile.jvm_lastModified_0)

AbFile.jvm_length_0 <- function(this) {
        return(JR.send(this$file, "jm_length_0"))
}
JR.defineMethod(AbFile.jclass, "jm_length_0", AbFile.jvm_length_0)

AbFile.jvm_createNewFile_0 <- function(this) {
        return(JR.send(this$file, "jm_createNewFile_0"))
}
JR.defineMethod(AbFile.jclass, "jm_createNewFile_0", AbFile.jvm_createNewFile_0)

AbFile.jvm_delete_0 <- function(this) {
        return(JR.send(this$file, "jm_delete_0"))
}
JR.defineMethod(AbFile.jclass, "jm_delete_0", AbFile.jvm_delete_0)

AbFile.jvm_deleteOnExit_0 <- function(this) {
        JR.send(this$file, "jm_deleteOnExit_0")
}
JR.defineMethod(AbFile.jclass, "jm_deleteOnExit_0", AbFile.jvm_deleteOnExit_0)

AbFile.jvm_list_0 <- function(this) {
        return(JR.send(this$file, "jm_list_0"))
}
JR.defineMethod(AbFile.jclass, "jm_list_0", AbFile.jvm_list_0)

AbFile.jvm_listWithFilter_1 <- function(this, filter) {
        return(JR.send(this$file, "jm_list_1", filter))
}
JR.defineMethod(AbFile.jclass, "jm_listWithFilter_1", AbFile.jvm_listWithFilter_1)

AbFile.jvm_listFiles_0 <- function(this) {
        return(JR.send(this$file, "jm_listFiles_0"))
}
JR.defineMethod(AbFile.jclass, "jm_listFiles_0", AbFile.jvm_listFiles_0)

AbFile.jvm_listFilesFileNameFilter_1 <- function(this, filter) {
        return(JR.send(this$file, "jm_listFiles_1", filter))
}
JR.defineMethod(AbFile.jclass, "jm_listFilesFileNameFilter_1", AbFile.jvm_listFilesFileNameFilter_1)

AbFile.jvm_listFilesFileFilter_1 <- function(this, filter) {
        return(JR.send(this$file, "jm_listFiles_1", filter))
}
JR.defineMethod(AbFile.jclass, "jm_listFilesFileFilter_1", AbFile.jvm_listFilesFileFilter_1)

AbFile.jvm_mkdir_0 <- function(this) {
        return(JR.send(this$file, "jm_mkdir_0"))
}
JR.defineMethod(AbFile.jclass, "jm_mkdir_0", AbFile.jvm_mkdir_0)

AbFile.jvm_mkdirs_0 <- function(this) {
        return(JR.send(this$file, "jm_mkdirs_0"))
}
JR.defineMethod(AbFile.jclass, "jm_mkdirs_0", AbFile.jvm_mkdirs_0)

AbFile.jvm_renameTo_1 <- function(this, dest) {
        return(JR.send(this$file, "jm_renameTo_1", JR.send(dest, "jm_getFile_0")))
}
JR.defineMethod(AbFile.jclass, "jm_renameTo_1", AbFile.jvm_renameTo_1)

AbFile.jvm_setLastModified_1 <- function(this, time) {
        return(JR.send(this$file, "jm_setLastModified_1", time))
}
JR.defineMethod(AbFile.jclass, "jm_setLastModified_1", AbFile.jvm_setLastModified_1)

AbFile.jvm_setReadOnly_0 <- function(this) {
        return(JR.send(this$file, "jm_setReadOnly_0"))
}
JR.defineMethod(AbFile.jclass, "jm_setReadOnly_0", AbFile.jvm_setReadOnly_0)

AbFile.jvm_setWritable_2 <- function(this, writable, ownerOnly) {
        return(JR.send(this$file, "jm_setExecutable_2", writable, ownerOnly))
}
JR.defineMethod(AbFile.jclass, "jm_setWritable_2", AbFile.jvm_setWritable_2)

AbFile.jvm_setWritable_1 <- function(this, writable) {
        return(JR.send(this$file, "jm_setWritable_1", writable))
}
JR.defineMethod(AbFile.jclass, "jm_setWritable_1", AbFile.jvm_setWritable_1)

AbFile.jvm_setReadable_2 <- function(this, readable, ownerOnly) {
        return(JR.send(this$file, "jm_setReadable_2", readable, ownerOnly))
}
JR.defineMethod(AbFile.jclass, "jm_setReadable_2", AbFile.jvm_setReadable_2)

AbFile.jvm_setReadable_1 <- function(this, readable) {
        return(JR.send(this$file, "jm_setReadable_1", readable))
}
JR.defineMethod(AbFile.jclass, "jm_setReadable_1", AbFile.jvm_setReadable_1)

AbFile.jvm_setExecutable_2 <- function(this, executable, ownerOnly) {
        return(JR.send(this$file, "jm_setExecutable_2", executable, ownerOnly))
}
JR.defineMethod(AbFile.jclass, "jm_setExecutable_2", AbFile.jvm_setExecutable_2)

AbFile.jvm_setExecutable_1 <- function(this, executable) {
        return(JR.send(this$file, "jm_setExecutable_1", executable))
}
JR.defineMethod(AbFile.jclass, "jm_setExecutable_1", AbFile.jvm_setExecutable_1)

AbFile.jvm_canExecute_0 <- function(this) {
        return(JR.send(this$file, "jm_canExecute_0"))
}
JR.defineMethod(AbFile.jclass, "jm_canExecute_0", AbFile.jvm_canExecute_0)

AbFile.jvm_getTotalSpace_0 <- function(this) {
        return(JR.send(this$file, "jm_getTotalSpace_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getTotalSpace_0", AbFile.jvm_getTotalSpace_0)

AbFile.jvm_getFreeSpace_0 <- function(this) {
        return(JR.send(this$file, "jm_getFreeSpace_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getFreeSpace_0", AbFile.jvm_getFreeSpace_0)

AbFile.jvm_getUsableSpace_0 <- function(this) {
        return(JR.send(this$file, "jm_getUsableSpace_0"))
}
JR.defineMethod(AbFile.jclass, "jm_getUsableSpace_0", AbFile.jvm_getUsableSpace_0)

AbFile.jvm_compareTo_1 <- function(this, pathname) {
        return(JR.send(this$file, "jm_compareTo_1", pathname))
}
JR.defineMethod(AbFile.jclass, "jm_compareTo_1", AbFile.jvm_compareTo_1)

AbFile.jvm_equals_1 <- function(this, obj) {
        return(JR.send(TsUtil.jm_getInstance_0(), "jm_equalsNotstring_2", this$file, obj))
}
JR.defineMethod(AbFile.jclass, "jm_equals_1", AbFile.jvm_equals_1)

AbFile.jvm_hashCode_0 <- function(this) {
        return(JR.hashCodeOf(this$file))
}
JR.defineMethod(AbFile.jclass, "jm_hashCode_0", AbFile.jvm_hashCode_0)

AbFile.jvm_toString_0 <- function(this) {
        return(JR.toString(this$file))
}
JR.defineMethod(AbFile.jclass, "jm_toString_0", AbFile.jvm_toString_0)



