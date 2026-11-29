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

#data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
FileUtil.jclass <- JR.newClass("FileUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, directory = NULL, logConfigTypeFactory = NULL, commonStrings = NULL, streamUtil = NULL, WRITE_LABEL = NULL, DATA_LABEL = NULL, WRITE_METHOD = NULL), FALSE)
FileUtil.jcell_instance <- NULL
FileUtil.jclinitDone <- FALSE
FileUtil.jclinit <- function() {
    if (!FileUtil.jclinitDone) {
        FileUtil.jclinitDone <<- TRUE
        FileUtil.jcell_instance <<- FileUtil.jnew_0()
    }
    invisible(NULL)
}
FileUtil.jstatic_instance <- function() { FileUtil.jclinit(); FileUtil.jcell_instance }
FileUtil.jsetstatic_instance <- function(jvalue) { FileUtil.jclinit(); FileUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FileUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    this$logConfigTypeFactory <- LogConfigTypeFactory.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$streamUtil <- StreamUtil.jm_getInstance_0()
    this$WRITE_LABEL <- "Write file: "
    this$DATA_LABEL <- " data: "
    this$WRITE_METHOD <- "write"
    invisible(NULL)
}

FileUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileUtil.jfields(this)
    invisible(this)
}
FileUtil.jnew_0 <- function() { this <- JR.newObject(FileUtil.jclass); FileUtil.jinit_0(this); this }

FileUtil.jm_getInstance_0 <- function() {
        return(FileUtil.jstatic_instance())
}

FileUtil.jvm_write_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(FileUtil.jclass, "jm_write_2", FileUtil.jvm_write_2)

FileUtil.jvm_write_3 <- function(this, inputStream, dataOutputStream, buffer) {
        tryCatch({
            {
            dataOutputStream <- JR.send(StreamUtil.jm_getInstance_0(), "jm_get_3", inputStream, dataOutputStream, buffer)
            JR.send(dataOutputStream, "jm_flush_0")
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", dataOutputStream)
        })
}
JR.defineMethod(FileUtil.jclass, "jm_write_3", FileUtil.jvm_write_3)

FileUtil.jvm_copy_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(FileUtil.jclass, "jm_copy_2", FileUtil.jvm_copy_2)

FileUtil.jvm_fixPath_4 <- function(this, file, path, realPath, cloud) {
        beginIndex <- JR.i32(JR.send(JR.send(file, "jm_getPath_0"), "jm_indexOf_1", cloud) + JR.length(cloud))
        endIndex <- JR.send(JR.send(file, "jm_getPath_0"), "jm_indexOf_1", JR.send(file, "jm_getName_0"))
        fixedPathString <- JR.concat(JR.str(JR.send(realPath, "jm_toFileSystemString_0")), JR.str(JR.send(JR.send(file, "jm_getPath_0"), "jm_substring_2", beginIndex, endIndex)))
        fixedPath <- AbPath.jnew_2(fixedPathString, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this$directory, "jm_create_1", fixedPath)
        string <- JR.send(fixedPath, "jm_toFileSystemString_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
            JR.send(this$logUtil, "jm_putF_3", string, this, "fixPath")
        }
        outPath <- AbPath.jnew_2(string, JR.send(file, "jm_getName_0"))
        return(outPath)
}
JR.defineMethod(FileUtil.jclass, "jm_fixPath_4", FileUtil.jvm_fixPath_4)

FileUtil.jvm_copyToCloud_4 <- function(this, jp1, jp2, jp3, jp4) {
}
JR.defineMethod(FileUtil.jclass, "jm_copyToCloud_4", FileUtil.jvm_copyToCloud_4)

FileUtil.jvm_copyToCloud_6 <- function(this, file, path, realPath, cloud, overwriteNewer, overwriteAll) {
        jcaught1 <- tryCatch({
            outPath <- JR.send(this, "jm_fixPath_4", file, path, realPath, cloud)
            outFile <- AbFile.jm_createAbFileFromAbPath_1(outPath)
            if (!JR.send(this, "jm_copyPrepare_4", file, outFile, overwriteNewer, overwriteAll)) {
                return(invisible(NULL))
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Out File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(outFile, "jm_getPath_0"))
                    JR.send(stringBuffer, "jm_append_1", " In File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
                    JR.send(stringBuffer, "jm_append_1", " to cloud.")
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyToCloud")
                }
            }
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", outFile)
            fileInputStream <- AbFileLocalInputStream.jnew_1(file)
            JR.send(this, "jm_copy_2", fileInputStream, dataOutputStream)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILEERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Error Copying File File: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(file))
                JR.send(stringBuffer, "jm_append_1", " to cloud.")
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyToCloud", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileUtil.jclass, "jm_copyToCloud_6", FileUtil.jvm_copyToCloud_6)

FileUtil.jvm_copyToCloud_2 <- function(this, file, outFile) {
        JR.send(this, "jm_copyToCloud_4", file, outFile, FALSE, FALSE)
}
JR.defineMethod(FileUtil.jclass, "jm_copyToCloud_2", FileUtil.jvm_copyToCloud_2)

FileUtil.jvm_copyPrepare_4 <- function(this, fromFile, toFile, overwriteNewer, overwriteAll) {
        if (JR.send(toFile, "jm_exists_0")) {
            stringBuffer <- StringMaker.jnew_0()
            if (overwriteAll) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", "Overwriting File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(toFile, "jm_getPath_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyFile")
                }
                JR.send(toFile, "jm_delete_0")
                JR.send(toFile, "jm_createNewFile_0")
            } else if (JR.send(toFile, "jm_lastModified_0") < JR.send(fromFile, "jm_lastModified_0") && overwriteNewer) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", "Newer by: ")
                    JR.send(stringBuffer, "jm_appendlong_1", JR.i64(JR.send(fromFile, "jm_lastModified_0") - JR.send(toFile, "jm_lastModified_0")))
                    JR.send(stringBuffer, "jm_append_1", "ms ")
                    JR.send(stringBuffer, "jm_append_1", "Copying File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(toFile, "jm_getPath_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyFile")
                }
                JR.send(toFile, "jm_delete_0")
                JR.send(toFile, "jm_createNewFile_0")
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", "File Already Exists")
                    if (overwriteNewer) {
                        JR.send(stringBuffer, "jm_append_1", " And Is Not Older")
                    } else {
                        JR.send(stringBuffer, "jm_append_1", " And Not A In Overwrite Mode")
                    }
                    JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP"))
                    JR.send(stringBuffer, "jm_append_1", JR.send(toFile, "jm_getPath_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyFile")
                }
                return(FALSE)
            }
        } else {
            JR.send(toFile, "jm_createNewFile_0")
        }
        return(TRUE)
}
JR.defineMethod(FileUtil.jclass, "jm_copyPrepare_4", FileUtil.jvm_copyPrepare_4)

FileUtil.jvm_copyFile_2 <- function(this, fromFile, toFile) {
        JR.send(this, "jm_copyFile_4", fromFile, toFile, FALSE, FALSE)
}
JR.defineMethod(FileUtil.jclass, "jm_copyFile_2", FileUtil.jvm_copyFile_2)

FileUtil.jvm_copyFile_4 <- function(this, fromFile, toFile, overwriteNewer, overwriteAll) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Copying ")
                JR.send(stringBuffer, "jm_appendlong_1", JR.send(fromFile, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", " bytes from File: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(fromFile, "jm_getPath_0"))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(toFile, "jm_getPath_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyFile")
            }
            if (!JR.send(this, "jm_copyPrepare_4", fromFile, toFile, overwriteNewer, overwriteAll)) {
                return(invisible(NULL))
            }
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", toFile)
            fileInputStream <- AbFileInputStream.jm_createFromAbFile_1(fromFile)
            JR.send(this, "jm_copy_2", fileInputStream, dataOutputStream)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILEERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Error Copying File fromFile: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(fromFile))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(toFile))
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyFile", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileUtil.jclass, "jm_copyFile_4", FileUtil.jvm_copyFile_4)

FileUtil.jm_getNewDirectory_1 <- function(fromFile) {
        newDirectory <- JR.send(fromFile, "jm_getPath_0")
        separatorChar <- JR.get(FilePathData.jm_getInstance_0(), "PATH_START")
        if (JR.send(AbIOSystem.jm_getInstance_0(), "jm_isType_1", "com.vobject.appengine.java.io")) {
            separatorChar <- JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")
        }
        lastIndex <- JR.lastIndexOf(newDirectory, separatorChar)
        if (lastIndex >= JR.length(newDirectory)) {
            newDirectory <- JR.substring(newDirectory, 0, JR.i32(JR.length(newDirectory) - 1))
            lastIndex <- JR.lastIndexOf(newDirectory, separatorChar)
        }
        return(JR.substring(newDirectory, lastIndex, JR.length(newDirectory)))
}

FileUtil.jvm_copyDirectoryPortion_6 <- function(this, fromDirectoryAbPath, toDirectoryAbPath, overwriteNewer, overwriteAll, current, total) {
        file <- AbFile.jm_createAbFileFromAbPath_1(fromDirectoryAbPath)
        if (!JR.send(file, "jm_isDirectory_0")) {
            JR.throw(Exception.jnew_1(JR.concat("Not a directory: ", JR.str(JR.send(file, "jm_getPath_0")))))
        }
        fileList <- JR.send(this$directory, "jm_search_2", file, TRUE)
        size <- JR.send(fileList, "jm_size_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Searched: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
        JR.send(stringBuffer, "jm_append_1", " Total: ")
        JR.send(stringBuffer, "jm_appendint_1", size)
        portion <- JR.i32(JR.idiv(size, total) + 1)
        start <- JR.imul(portion, current)
        end <- JR.i32(start + portion)
        if (end > size) {
            end <- size
        }
        JR.send(stringBuffer, "jm_append_1", " Section: ")
        JR.send(stringBuffer, "jm_appendint_1", start)
        JR.send(stringBuffer, "jm_append_1", " - ")
        JR.send(stringBuffer, "jm_appendint_1", end)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copySomeFilesToDirectory()")
        }
        nextFile <- NULL
        {
            index <- start
            while (index < end) {
            nextFile <- JR.send(fileList, "jm_get_1", index)
            if (JR.send(nextFile, "jm_isDirectory_0")) {
                invisible(NULL)
            } else {
                path <- JR.send(AbPath.jnew_2(JR.send(nextFile, "jm_getPath_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), "jm_getPath_0")
                beginIndex <- JR.send(JR.send(fromDirectoryAbPath, "jm_getPath_0"), "jm_length_0")
                if (JR.indexOf(path, URLGLOBALS.jm_getWebappPath_0()) < 0) {
                    beginIndex <- JR.i32(beginIndex - (JR.send(JR.send(AbPath.jnew_2(URLGLOBALS.jm_getWebappPath_0(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), "jm_getPath_0"), "jm_length_0")))
                }
                newPath <- JR.concat(JR.str(JR.send(toDirectoryAbPath, "jm_toFileSystemString_0")), JR.str(JR.substring(path, beginIndex)))
                toFile <- AbFile.jm_createAbFileFromAbPath_1(AbPath.jnew_2(newPath, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
                JR.send(this, "jm_copyFile_4", nextFile, toFile, overwriteNewer, overwriteAll)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(FileUtil.jclass, "jm_copyDirectoryPortion_6", FileUtil.jvm_copyDirectoryPortion_6)

FileUtil.jvm_copyDirectory_2 <- function(this, fromFile, to) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Copying Directory from: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(fromFile, "jm_getPath_0"))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(to, "jm_getPath_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyDirectory")
            }
            newDirectory <- FileUtil.jm_getNewDirectory_1(fromFile)
            newDirectoryAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.concat(JR.str(JR.send(to, "jm_getPath_0")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))), JR.str(newDirectory)), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            if (!JR.send(this$directory, "jm_create_1", newDirectoryAbPath)) {
                JR.throw(Exception.jnew_1(JR.concat("Failed to create directory: ", JR.str(newDirectoryAbPath))))
            }
            fileArray <- FileWrapperUtil.jm_wrapFiles_1(JR.send(fromFile, "jm_listFiles_0"))
            size <- JR.alength(fileArray)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILE"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Copying ")
                JR.send(stringBuffer, "jm_appendint_1", size)
                JR.send(stringBuffer, "jm_append_1", " files from: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(fromFile, "jm_getPath_0"))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(to, "jm_getPath_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyDirectory")
            }
            file <- NULL
            {
                index <- 0
                while (index < size) {
                file <- JR.aget(fileArray, index)
                if (JR.send(file, "jm_isFile_0")) {
                    JR.send(this, "jm_copyFile_2", file, AbFile.jm_createAbFilePathAndName_2(JR.toString(newDirectoryAbPath), JR.send(file, "jm_getName_0")))
                } else if (JR.send(file, "jm_isDirectory_0")) {
                    JR.send(this, "jm_copyDirectory_2", file, AbFile.jm_createAbFileFromAbPath_1(newDirectoryAbPath))
                } else {
                    JR.throw(Exception.jnew_1("File Copy Error"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(this$logConfigTypeFactory, "FILEERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Error Copying Directory fromFile: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(fromFile))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(to))
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), FileUtil.jm_getInstance_0(), "copyDirectory", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileUtil.jclass, "jm_copyDirectory_2", FileUtil.jvm_copyDirectory_2)

FileUtil.jvm_shouldSkip_2 <- function(this, file, skipFiles) {
        size <- JR.alength(skipFiles)
        skipFile <- NULL
        {
            index <- 0
            while (index < size) {
            skipFile <- JR.aget(skipFiles, index)
            if (JR.send(JR.send(file, "jm_getPath_0"), "jm_compareTo_1", skipFile) == 0) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(FileUtil.jclass, "jm_shouldSkip_2", FileUtil.jvm_shouldSkip_2)

FileUtil.jvm_loadFileAsList_3 <- function(this, file, max, byteArray1) {
        return(JR.send(FileUtil2.jm_getInstance_0(), "jm_loadFileAsList_3", file, max, byteArray1))
}
JR.defineMethod(FileUtil.jclass, "jm_loadFileAsList_3", FileUtil.jvm_loadFileAsList_3)



