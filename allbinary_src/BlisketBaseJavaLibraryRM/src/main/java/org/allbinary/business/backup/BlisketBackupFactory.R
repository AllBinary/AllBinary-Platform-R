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
# package org.allbinary.business.backup

BlisketBackupFactory.jclass <- JR.newClass("BlisketBackupFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL, commonStrings = NULL, directory = NULL), FALSE)
BlisketBackupFactory.jcell_instance <- NULL
BlisketBackupFactory.jclinitDone <- FALSE
BlisketBackupFactory.jclinit <- function() {
    if (!BlisketBackupFactory.jclinitDone) {
        BlisketBackupFactory.jclinitDone <<- TRUE
        BlisketBackupFactory.jcell_instance <<- BlisketBackupFactory.jnew_0()
    }
    invisible(NULL)
}
BlisketBackupFactory.jstatic_instance <- function() { BlisketBackupFactory.jclinit(); BlisketBackupFactory.jcell_instance }
BlisketBackupFactory.jsetstatic_instance <- function(jvalue) { BlisketBackupFactory.jclinit(); BlisketBackupFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BlisketBackupFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    invisible(NULL)
}
BlisketBackupFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BlisketBackupFactory.jfields(this)
    invisible(this)
}
BlisketBackupFactory.jnew_0 <- function() { this <- JR.newObject(BlisketBackupFactory.jclass); BlisketBackupFactory.jinit_0(this); this }

BlisketBackupFactory.jm_getInstance_0 <- function() {
        return(BlisketBackupFactory.jstatic_instance())
}

BlisketBackupFactory.jvm_getFileBasicArrayList_1 <- function(this, pathString) {
        path <- AbPath.jnew_2(pathString, JR.get(this$stringUtil, "EMPTY_STRING"))
        file <- AbFile.jm_createAbFileFromAbPath_1(path)
        return(JR.send(this$directory, "jm_search_2", file, TRUE))
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_getFileBasicArrayList_1", BlisketBackupFactory.jvm_getFileBasicArrayList_1)

BlisketBackupFactory.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "backup()")
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH"))
            backupPath <- JR.toString(stringBuffer)
            path <- AbPath.jnew_2(backupPath, JR.get(this$stringUtil, "EMPTY_STRING"))
            fileBasicArrayList <- JR.send(this, "jm_getFileBasicArrayList_1", backupPath)
            JR.send(this, "jm_backup_2", fileBasicArrayList, JR.concat(JR.str(JR.send(path, "jm_toFileSystemString_0")), "backup.zip"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_backup_0", BlisketBackupFactory.jvm_backup_0)

BlisketBackupFactory.jvm_backupViews_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "backupViews()")
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH"))
            backupPath <- JR.toString(stringBuffer)
            path <- AbPath.jnew_2(backupPath, JR.get(this$stringUtil, "EMPTY_STRING"))
            fileBasicArrayList <- BasicArrayListD.jnew_0()
            storeFrontsEntity <- JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0")
            storeFrontNamesBasicArrayList <- JR.send(storeFrontsEntity, "jm_getStoreFrontNames_0")
            size <- JR.send(storeFrontNamesBasicArrayList, "jm_size_0")
            nextStore <- NULL
            viewsPath <- NULL
            {
                index <- 0
                while (index < size) {
                nextStore <- JR.send(storeFrontNamesBasicArrayList, "jm_get_1", index)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
                JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "VIEWS_PATH"))
                JR.send(stringBuffer, "jm_append_1", nextStore)
                viewsPath <- JR.toString(stringBuffer)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Backup Store Views: ")
                JR.send(stringBuffer, "jm_append_1", nextStore)
                JR.send(stringBuffer, "jm_append_1", " from: ")
                JR.send(stringBuffer, "jm_append_1", viewsPath)
                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, "backupViews()")
                JR.send(fileBasicArrayList, "jm_addAllList_1", JR.send(this, "jm_getFileBasicArrayList_1", viewsPath))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_backup_2", fileBasicArrayList, JR.concat(JR.str(JR.send(path, "jm_toFileSystemString_0")), "backupViews.zip"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backupViews()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_backupViews_0", BlisketBackupFactory.jvm_backupViews_0)

BlisketBackupFactory.jvm_backupResources_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "backupResources()")
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH"))
            backupPath <- JR.toString(stringBuffer)
            path <- AbPath.jnew_2(backupPath, JR.get(this$stringUtil, "EMPTY_STRING"))
            fileBasicArrayList <- BasicArrayListD.jnew_0()
            storeFrontsEntity <- JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0")
            storeFrontNamesBasicArrayList <- JR.send(storeFrontsEntity, "jm_getStoreFrontNames_0")
            size <- JR.send(storeFrontNamesBasicArrayList, "jm_size_0")
            nextStore <- NULL
            storeFrontInterface <- NULL
            resourcesPath <- NULL
            {
                index <- 0
                while (index < size) {
                nextStore <- JR.send(storeFrontNamesBasicArrayList, "jm_get_1", index)
                storeFrontInterface <- JR.send(storeFrontsEntity, "jm_getStoreFrontInterface_1", nextStore)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0"))
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getCategoryPath_0"))
                resourcesPath <- JR.toString(stringBuffer)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Backup Store Resrouces: ")
                JR.send(stringBuffer, "jm_append_1", nextStore)
                JR.send(stringBuffer, "jm_append_1", " from: ")
                JR.send(stringBuffer, "jm_append_1", resourcesPath)
                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, "backupResources()")
                JR.send(fileBasicArrayList, "jm_addAllList_1", JR.send(this, "jm_getFileBasicArrayList_1", resourcesPath))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_backup_2", fileBasicArrayList, JR.concat(JR.str(JR.send(path, "jm_toFileSystemString_0")), "backupResources.zip"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backupResources()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_backupResources_0", BlisketBackupFactory.jvm_backupResources_0)

BlisketBackupFactory.jvm_backupJsps_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "backupJsps()")
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "BACKUP_PATH"))
            backupPath <- JR.toString(stringBuffer)
            path <- AbPath.jnew_2(backupPath, JR.get(this$stringUtil, "EMPTY_STRING"))
            fileBasicArrayList <- BasicArrayListD.jnew_0()
            storeFrontsEntity <- JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0")
            storeFrontNamesBasicArrayList <- JR.send(storeFrontsEntity, "jm_getStoreFrontNames_0")
            size <- JR.send(storeFrontNamesBasicArrayList, "jm_size_0")
            nextStore <- NULL
            {
                index <- 0
                while (index < size) {
                nextStore <- JR.send(storeFrontNamesBasicArrayList, "jm_get_1", index)
                PreLogUtil.jm_put_3(JR.concat("Backup Store Jsps: ", JR.str(nextStore)), this, "backupJsps()")
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
                JR.send(stringBuffer, "jm_append_1", nextStore)
                JR.send(fileBasicArrayList, "jm_addAllList_1", JR.send(this, "jm_getFileBasicArrayList_1", JR.toString(stringBuffer)))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_backup_2", fileBasicArrayList, JR.concat(JR.str(JR.send(path, "jm_toFileSystemString_0")), "backupJsps.zip"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backupJsps()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_backupJsps_0", BlisketBackupFactory.jvm_backupJsps_0)

BlisketBackupFactory.jvm_backup_2 <- function(this, fileBasicArrayList, zipFile) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "ZipFile: ")
            JR.send(stringBuffer, "jm_append_1", zipFile)
            JR.send(stringBuffer, "jm_append_1", " BasicArrayList: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(fileBasicArrayList, "jm_size_0"))
            PreLogUtil.jm_put_3(JR.concat("Creating Backup Zip File: ", JR.str(JR.toString(stringBuffer))), this, "backup()")
            JR.send(ZipFileUtil.jm_getInstance_0(), "jm_create_2", zipFile, fileBasicArrayList)
            JR.send(this$logUtil, "jm_putF_3", "Created Backup Zip File", this, "backup()")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BlisketBackupFactory.jclass, "jm_backup_2", BlisketBackupFactory.jvm_backup_2)



