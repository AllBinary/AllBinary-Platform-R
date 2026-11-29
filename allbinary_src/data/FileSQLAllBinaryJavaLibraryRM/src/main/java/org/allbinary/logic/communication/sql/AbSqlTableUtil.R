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
# package org.allbinary.logic.communication.sql

AbSqlTableUtil.jclass <- JR.newClass("AbSqlTableUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, EXTENSION = NULL, END = NULL, SAVING_BACKUP_PATH = NULL, FILE_LABEL = NULL, METHOD_RESTORE_TABLE = NULL, METHOD_BACKUP_TABLE = NULL, METHOD_BACKUP_FILE = NULL, METHOD_GET_OUTPUT_STREAM = NULL, TABLE_CREATION_SUCCESS = NULL, DROPPED_SUCCESS = NULL, SAVING = NULL, APPENDING = NULL, TABLE_LABEL = NULL, BACKUP_SUCCESS = NULL, ERROR_CREATING = NULL, TOTAL_LABEL = NULL, SECTION_LABEL = NULL, DASH = NULL, PORTION_RESTORED = NULL, specialCharArray = NULL, NEW_LINE = NULL, stringUtil = NULL, commonStrings = NULL, commonSeps = NULL, sqlStrings = NULL), FALSE)
AbSqlTableUtil.jcell_instance <- NULL
AbSqlTableUtil.jclinitDone <- FALSE
AbSqlTableUtil.jclinit <- function() {
    if (!AbSqlTableUtil.jclinitDone) {
        AbSqlTableUtil.jclinitDone <<- TRUE
        AbSqlTableUtil.jcell_instance <<- AbSqlTableUtil.jnew_0()
    }
    invisible(NULL)
}
AbSqlTableUtil.jstatic_instance <- function() { AbSqlTableUtil.jclinit(); AbSqlTableUtil.jcell_instance }
AbSqlTableUtil.jsetstatic_instance <- function(jvalue) { AbSqlTableUtil.jclinit(); AbSqlTableUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AbSqlTableUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$EXTENSION <- ".adb"
    this$END <- "')\n"
    this$SAVING_BACKUP_PATH <- "Saving Backup: Path: "
    this$FILE_LABEL <- " File: "
    this$METHOD_RESTORE_TABLE <- "restoreTable()"
    this$METHOD_BACKUP_TABLE <- "backupTable()"
    this$METHOD_BACKUP_FILE <- "backupFile()"
    this$METHOD_GET_OUTPUT_STREAM <- "getOutputStream()"
    this$TABLE_CREATION_SUCCESS <- "Table Creation Successful: "
    this$DROPPED_SUCCESS <- " Dropped Successfully"
    this$SAVING <- "Saving: "
    this$APPENDING <- "Appending: "
    this$TABLE_LABEL <- "Table: "
    this$BACKUP_SUCCESS <- " Backup Success"
    this$ERROR_CREATING <- "Error Creating: "
    this$TOTAL_LABEL <- " Total: "
    this$SECTION_LABEL <- " Section: "
    this$DASH <- " - "
    this$PORTION_RESTORED <- " Portion Restored"
    this$specialCharArray <- JR.arrayOf(numeric(0), 10, 12, 13)
    this$NEW_LINE <- "\\n"
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$sqlStrings <- SqlStrings.jm_getInstance_0()
    invisible(NULL)
}
AbSqlTableUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbSqlTableUtil.jfields(this)
    invisible(this)
}
AbSqlTableUtil.jnew_0 <- function() { this <- JR.newObject(AbSqlTableUtil.jclass); AbSqlTableUtil.jinit_0(this); this }

AbSqlTableUtil.jm_getInstance_0 <- function() {
        return(AbSqlTableUtil.jstatic_instance())
}

AbSqlTableUtil.jvm_getOutputStream_2 <- function(this, backupPath, tableName) {
        jcaught1 <- tryCatch({
            fileName <- JR.concat(JR.str(tableName), JR.str(this$EXTENSION))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SAVING), JR.str(tableName)), this, this$METHOD_GET_OUTPUT_STREAM)
            }
            backupFilePath <- AbPath.jnew_2(backupPath, fileName)
            backupFile <- AbFile.jm_createAbFile_1(backupFilePath)
            if (JR.send(backupFile, "jm_exists_0")) {
                JR.send(this, "jm_backupFile_3", backupFilePath, backupPath, tableName)
                JR.send(backupFile, "jm_delete_0")
            }
            JR.send(backupFile, "jm_createNewFile_0")
            outputStream <- AbFileOutputStream.jnew_1(backupFile)
            return(outputStream)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Create File", this, this$METHOD_GET_OUTPUT_STREAM, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_getOutputStream_2", AbSqlTableUtil.jvm_getOutputStream_2)

AbSqlTableUtil.jvm_backupFile_3 <- function(this, path, backupPath, tableName) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            timeLong <- JR.send(calendar, "jm_getTimeInMillis_0")
            time <- JR.toString(timeLong)
            stringBuffer <- StringMaker.jnew_0()
            fileName <- JR.concat(JR.str(tableName), JR.str(this$EXTENSION))
            JR.send(stringBuffer, "jm_append_1", backupPath)
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            JR.send(stringBuffer, "jm_append_1", time)
            backupAbPath <- AbPath.jnew_1(JR.toString(stringBuffer))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", this$SAVING_BACKUP_PATH)
                JR.send(stringBuffer, "jm_append_1", JR.send(backupAbPath, "jm_toFileSystemString_0"))
                JR.send(stringBuffer, "jm_append_1", this$FILE_LABEL)
                JR.send(stringBuffer, "jm_append_1", fileName)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_BACKUP_FILE)
            }
            Directory.jm_create_1(backupAbPath)
            backupFileBak <- AbFile.jm_createAbFile_1(JR.send(backupAbPath, "jm_toFileSystemString_0"))
            JR.send(backupFileBak, "jm_createNewFile_0")
            JR.send(FileUtil.jm_getInstance_0(), "jm_copy_2", path, backupAbPath)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$METHOD_BACKUP_FILE, e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_backupFile_3", AbSqlTableUtil.jvm_backupFile_3)

AbSqlTableUtil.jvm_convertNewLines_1 <- function(this, value) {
        stringBuffer <- StringMaker.jnew_0()
        index <- 0
        lastIndex <- 0
        while (index < JR.length(value)) {
            index <- JR.indexOf(value, JR.aget(this$specialCharArray, 0), lastIndex)
            if (index != JR.i32(-1)) {
                nextLine <- JR.substring(value, lastIndex, JR.i32(index - 1))
                JR.send(stringBuffer, "jm_append_1", nextLine)
                JR.send(stringBuffer, "jm_append_1", this$NEW_LINE)
                lastIndex <- JR.i32(index + 1)
            } else {
                break
            }
        }
        if (lastIndex < JR.length(value)) {
            JR.send(stringBuffer, "jm_append_1", JR.substring(value, lastIndex, JR.length(value)))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_convertNewLines_1", AbSqlTableUtil.jvm_convertNewLines_1)

AbSqlTableUtil.jvm_backupTable_1 <- function(this, abSqlTable) {
        tableName <- JR.send(abSqlTable, "jm_getTableName_0")
        jcaught1 <- tryCatch({
            count <- 0
            sqlStatement <- JR.concat(JR.str(JR.get(this$sqlStrings, "SELECT_ALL_FROM")), JR.str(tableName))
            path <- JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH")))
            if (!Directory.jm_create_1(AbPath.jnew_1(path))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ERROR_CREATING), JR.str(path)), this, this$METHOD_BACKUP_TABLE)
                }
            }
            rset <- JR.send(abSqlTable, "jm_executeSQLStatement_1", sqlStatement)
            rsmd <- JR.send(rset, "jm_getMetaData_0")
            colNum <- JR.send(rsmd, "jm_getColumnCount_0")
            QUERY_START <- JR.toString(JR.send(JR.send(JR.send(StringBuilder.jnew_0(), "jm_append_1", JR.get(this$sqlStrings, "INSERT_INTO")), "jm_append_1", tableName), "jm_append_1", JR.get(this$sqlStrings, "VALUES")))
            stringBuffer <- StringMaker.jnew_0()
            outputStream <- JR.send(this, "jm_getOutputStream_2", path, tableName)
            while (JR.send(rset, "jm_next_0")) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", QUERY_START)
                {
                    i <- 1
                    while (i < colNum) {
                    value <- JR.send(rset, "jm_getString_1", i)
                    JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_convertNewLines_1", value))
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SINGLE_QUOTE_COMMA_SEP"))
                        i <- JR.i32(i + 1)
                    }
                }
                JR.send(stringBuffer, "jm_append_1", JR.send(rset, "jm_getString_1", colNum))
                JR.send(stringBuffer, "jm_append_1", this$END)
                sqlStatementLine <- JR.toString(stringBuffer)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$APPENDING), JR.str(sqlStatementLine)), this, this$METHOD_BACKUP_TABLE)
                }
                JR.send(outputStream, "jm_write_1", JR.getBytes(sqlStatementLine))
            }
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", outputStream)
            return(JR.concat(JR.str(JR.concat(JR.str(this$TABLE_LABEL), JR.str(tableName))), JR.str(this$BACKUP_SUCCESS)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Backup Table Failed\nSQL Statement", this, this$METHOD_BACKUP_TABLE, e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(this$TABLE_LABEL), JR.str(tableName))), " Backup Failed"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_backupTable_1", AbSqlTableUtil.jvm_backupTable_1)

AbSqlTableUtil.jvm_restoreTable_2 <- function(this, abSqlTable, portion) {
        tableName <- JR.send(abSqlTable, "jm_getTableName_0")
        jcaught1 <- tryCatch({
            path <- JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH")))
            current <- JR.send(JR.send(portion, "jm_getCurrent_0"), "jm_intValue_0")
            if (current == 0) {
                if (Directory.jm_create_1(AbPath.jnew_1(path))) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ERROR_CREATING), JR.str(path)), this, this$METHOD_RESTORE_TABLE)
                    }
                }
            }
            backupFile <- AbFile.jm_createAbFile_2(path, JR.concat(JR.str(tableName), JR.str(this$EXTENSION)))
            bufferedLineReader <- BufferedLineReader.jnew_1(backupFile)
            size <- JR.send(bufferedLineReader, "jm_getSize_0")
            section <- JR.i64(JR.ldiv(size, JR.send(JR.send(portion, "jm_getTotal_0"), "jm_intValue_0")) + 1)
            start <- JR.i64(section * current)
            end <- JR.i64(start + section)
            if (end > size) {
                end <- size
            }
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$TOTAL_LABEL)
            JR.send(stringBuffer, "jm_append_1", size)
            JR.send(stringBuffer, "jm_append_1", this$SECTION_LABEL)
            JR.send(stringBuffer, "jm_append_1", start)
            JR.send(stringBuffer, "jm_append_1", this$DASH)
            JR.send(stringBuffer, "jm_append_1", end)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_RESTORE_TABLE)
            }
            JR.send(bufferedLineReader, "jm_readUpToLines_1", start)
            line <- JR.get(this$stringUtil, "EMPTY_STRING")
            while (JR.send(bufferedLineReader, "jm_getCurrent_0") < end && JR.send(bufferedLineReader, "jm_ready_0")) {
                line <- JR.send(bufferedLineReader, "jm_readLine_0")
                if (JR.length(line) > 1) {
                    JR.send(abSqlTable, "jm_executeSQLStatement_1", line)
                }
            }
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
            JR.send(stringBuffer, "jm_append_1", this$TABLE_LABEL)
            JR.send(stringBuffer, "jm_append_1", tableName)
            JR.send(stringBuffer, "jm_append_1", this$PORTION_RESTORED)
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Restore Table Failed\nSQL Statement", this, this$METHOD_RESTORE_TABLE, e)
            }
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$TABLE_LABEL)
            JR.send(stringBuffer, "jm_append_1", tableName)
            JR.send(stringBuffer, "jm_append_1", " Restoration Failed")
            return(JR.toString(stringBuffer))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_restoreTable_2", AbSqlTableUtil.jvm_restoreTable_2)



