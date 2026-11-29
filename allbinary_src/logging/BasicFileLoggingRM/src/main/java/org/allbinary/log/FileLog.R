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
# package org.allbinary.log

FileLog.jclass <- JR.newClass("FileLog", function() JObject.jclass, function() list(),
    list(), FALSE)
FileLog.jcell_stringUtil <- NULL
FileLog.jcell_logLength <- 0
FileLog.jcell_logPath <- NULL
FileLog.jcell_extension <- NULL
FileLog.jcell_fileName <- NULL
FileLog.jcell_backupFileName <- NULL
FileLog.jcell_ORG_ALLBINARY <- NULL
FileLog.jcell_firstTime <- FALSE
FileLog.jcell_logFile <- NULL
FileLog.jcell_logFileBak <- NULL
FileLog.jcell_fileOut <- NULL
FileLog.jcell_backupIndex <- 0
FileLog.jclinitDone <- FALSE
FileLog.jclinit <- function() {
    if (!FileLog.jclinitDone) {
        FileLog.jclinitDone <<- TRUE
        FileLog.jcell_stringUtil <<- StringUtil.jm_getInstance_0()
        FileLog.jcell_logLength <<- 33000000
        FileLog.jcell_logPath <<- "g:\\log\\"
        FileLog.jcell_extension <<- "dat"
        FileLog.jcell_fileName <<- JR.newString(JR.concat("log.", JR.str(FileLog.jstatic_extension())))
        FileLog.jcell_backupFileName <<- JR.send(FileLog.jstatic_fileName(), "jm_concat_1", ".bak")
        FileLog.jcell_ORG_ALLBINARY <<- "org.allbinary: "
        FileLog.jcell_firstTime <<- TRUE
        FileLog.jcell_logFile <<- File.jnew_2(FileLog.jstatic_logPath(), FileLog.jstatic_fileName())
    }
    invisible(NULL)
}
FileLog.jstatic_stringUtil <- function() { FileLog.jclinit(); FileLog.jcell_stringUtil }
FileLog.jsetstatic_stringUtil <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_stringUtil <<- jvalue; invisible(jvalue) }
FileLog.jstatic_logLength <- function() { FileLog.jclinit(); FileLog.jcell_logLength }
FileLog.jsetstatic_logLength <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_logLength <<- jvalue; invisible(jvalue) }
FileLog.jstatic_logPath <- function() { FileLog.jclinit(); FileLog.jcell_logPath }
FileLog.jsetstatic_logPath <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_logPath <<- jvalue; invisible(jvalue) }
FileLog.jstatic_extension <- function() { FileLog.jclinit(); FileLog.jcell_extension }
FileLog.jsetstatic_extension <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_extension <<- jvalue; invisible(jvalue) }
FileLog.jstatic_fileName <- function() { FileLog.jclinit(); FileLog.jcell_fileName }
FileLog.jsetstatic_fileName <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_fileName <<- jvalue; invisible(jvalue) }
FileLog.jstatic_backupFileName <- function() { FileLog.jclinit(); FileLog.jcell_backupFileName }
FileLog.jsetstatic_backupFileName <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_backupFileName <<- jvalue; invisible(jvalue) }
FileLog.jstatic_ORG_ALLBINARY <- function() { FileLog.jclinit(); FileLog.jcell_ORG_ALLBINARY }
FileLog.jsetstatic_ORG_ALLBINARY <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_ORG_ALLBINARY <<- jvalue; invisible(jvalue) }
FileLog.jstatic_firstTime <- function() { FileLog.jclinit(); FileLog.jcell_firstTime }
FileLog.jsetstatic_firstTime <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_firstTime <<- jvalue; invisible(jvalue) }
FileLog.jstatic_logFile <- function() { FileLog.jclinit(); FileLog.jcell_logFile }
FileLog.jsetstatic_logFile <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_logFile <<- jvalue; invisible(jvalue) }
FileLog.jstatic_logFileBak <- function() { FileLog.jclinit(); FileLog.jcell_logFileBak }
FileLog.jsetstatic_logFileBak <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_logFileBak <<- jvalue; invisible(jvalue) }
FileLog.jstatic_fileOut <- function() { FileLog.jclinit(); FileLog.jcell_fileOut }
FileLog.jsetstatic_fileOut <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_fileOut <<- jvalue; invisible(jvalue) }
FileLog.jstatic_backupIndex <- function() { FileLog.jclinit(); FileLog.jcell_backupIndex }
FileLog.jsetstatic_backupIndex <- function(jvalue) { FileLog.jclinit(); FileLog.jcell_backupIndex <<- jvalue; invisible(jvalue) }

FileLog.jfields <- function(this) {
    invisible(NULL)
}

FileLog.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileLog.jfields(this)
    invisible(this)
}
FileLog.jnew_0 <- function() { this <- JR.newObject(FileLog.jclass); FileLog.jinit_0(this); this }

FileLog.jm_createLogFile_0 <- function() {
        jcaught1 <- tryCatch({
            FileLog.jsetstatic_logFile(File.jnew_2(FileLog.jstatic_logPath(), FileLog.jstatic_fileName()))
            if (!FileLog.jstatic_firstTime()) {
                FileLog.jsetstatic_fileOut(BufferedWriter.jnew_1(FileWriter.jnew_1(FileLog.jstatic_logFile())))
            } else {
                FileLog.jsetstatic_firstTime(FALSE)
                raFile <- RandomAccessFile.jnew_2(FileLog.jstatic_logFile(), "rw")
                JR.send(raFile, "jm_seek_1", JR.send(raFile, "jm_length_0"))
                FileLog.jsetstatic_fileOut(BufferedWriter.jnew_1(FileWriter.jnew_1(JR.send(raFile, "jm_getFD_0"))))
            }
            canWrite <- JR.send(FileLog.jstatic_logFile(), "jm_canWrite_0")
            return(canWrite)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.println(JR.str(JR.concat("Error Creating Log: ", JR.str(e))))
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}

FileLog.jm_createLogFileBackup_0 <- function() {
        jcaught1 <- tryCatch({
            stringMaker <- StringMaker.jnew_0()
            FileLog.jsetstatic_logFileBak(File.jnew_2(FileLog.jstatic_logPath(), JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", FileLog.jstatic_backupFileName()), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "PERIOD")), "jm_appendint_1", FileLog.jstatic_backupIndex()))))
            while (JR.send(FileLog.jstatic_logFileBak(), "jm_isFile_0")) {
                FileLog.jsetstatic_backupIndex(JR.i32(FileLog.jstatic_backupIndex() + 1))
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                FileLog.jsetstatic_logFileBak(File.jnew_2(FileLog.jstatic_logPath(), JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", FileLog.jstatic_backupFileName()), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "PERIOD")), "jm_appendint_1", FileLog.jstatic_backupIndex()))))
            }
            line <- ""
            tmpOut <- BufferedWriter.jnew_1(FileWriter.jnew_1(FileLog.jstatic_logFileBak()))
            tmpIn <- BufferedReader.jnew_1(FileReader.jnew_1(FileLog.jstatic_logFile()))
            while (JR.send(tmpIn, "jm_ready_0")) {
                line <- JR.send(tmpIn, "jm_readLine_0")
                JR.send(tmpOut, "jm_write_3", line, 0, JR.length(line))
                JR.send(tmpOut, "jm_newLine_0")
            }
            JR.send(tmpOut, "jm_flush_0")
            JR.send(tmpOut, "jm_close_0")
            JR.send(tmpIn, "jm_close_0")
            JR.send(FileLog.jstatic_logFile(), "jm_delete_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.println(JR.str(JR.concat("Error Creating Backup: ", JR.str(e))))
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}

FileLog.jm_put_3 <- function(jp1, jp2, jp3) {
}

FileLog.jm_put_4 <- function(jp1, jp2, jp3, jp4) {
}

FileLog.jm_getFilePath_0 <- function() {
        return(JR.concat(JR.str(FileLog.jstatic_logPath()), JR.str(FileLog.jstatic_fileName())))
}



