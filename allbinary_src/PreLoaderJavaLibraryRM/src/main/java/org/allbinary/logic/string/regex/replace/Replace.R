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
# package org.allbinary.logic.string.regex.replace

Replace.jclass <- JR.newClass("Replace", function() JObject.jclass, function() list(),
    list(logUtil = NULL, j2seUtil = NULL, REPLACERS_ = NULL, ALL = NULL, FOUND_KEY = NULL, hashMap = NULL), FALSE)
Replace.jclinitDone <- FALSE
Replace.jclinit <- function() {
    if (!Replace.jclinitDone) {
        Replace.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Replace.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$j2seUtil <- J2SEUtil.jm_getInstance_0()
    this$REPLACERS_ <- "Replacers: "
    this$ALL <- "all"
    this$FOUND_KEY <- "found key total: "
    invisible(NULL)
    invisible(NULL)
}

Replace.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
Replace.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Replace.jclass); Replace.jinit_2(this, jp1, jp2); this }

Replace.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    Replace.jfields(this)
        this$hashMap <- hashMap
    invisible(this)
}
Replace.jnew_1 <- function(jp1) { this <- JR.newObject(Replace.jclass); Replace.jinit_1(this, jp1); this }

Replace.jvm_all_1 <- function(this, replace) {
        return(JR.send(this, "jm_upTo_2", replace, Integer.jstatic_MIN_VALUE()))
}
JR.defineMethod(Replace.jclass, "jm_all_1", Replace.jvm_all_1)

Replace.jvm_upTo_2 <- function(this, replace, total) {
        newStringBuffer <- StringMaker.jnew_0()
        totalNumberOfReplaces <- 0
        keys <- NULL
        values <- NULL
        keyArray <- JR.send(this$j2seUtil, "jm_getHashMapAsArray_1", this$hashMap)
        size <- JR.alength(keyArray)
        {
            index2 <- 0
            while (index2 < size) {
            keys <- JR.aget(keyArray, index2)
            values <- JR.send(this$hashMap, "jm_get_1", keys)
            foundTotal <- 0
            index <- 0
            nextKey <- NULL
            end <- 0
            nextSecondKey <- NULL
            begin2 <- 0
            while (index < JR.length(replace)) {
                begin <- JR.indexOf(replace, JR.aget(keys, 0), index)
                if (begin != JR.i32(-1)) {
                    foundTotal <- JR.i64(foundTotal + 1)
                    if (JR.irem(foundTotal, 100) == 0) {
                        JR.println(JR.str(JR.concat(JR.str(this$FOUND_KEY), JR.str(foundTotal))))
                    }
                    nextKey <- JR.aget(keys, 0)
                    end <- JR.i32(begin + JR.length(nextKey))
                    JR.send(newStringBuffer, "jm_delete_2", 0, JR.send(newStringBuffer, "jm_length_0"))
                    JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, 0, begin))
                    JR.send(newStringBuffer, "jm_append_1", JR.aget(values, 0))
                    index <- JR.send(newStringBuffer, "jm_length_0")
                    JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, end, JR.length(replace)))
                    replace <- JR.toString(newStringBuffer)
                    if (JR.alength(keys) > 1) {
                        nextSecondKey <- JR.aget(keys, 1)
                        begin2 <- JR.indexOf(replace, nextSecondKey, index)
                        if (begin2 != JR.i32(-1)) {
                            end2 <- JR.i32(begin2 + JR.length(nextSecondKey))
                            JR.send(newStringBuffer, "jm_delete_2", 0, JR.send(newStringBuffer, "jm_length_0"))
                            JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, 0, begin2))
                            JR.send(newStringBuffer, "jm_append_1", JR.aget(values, 1))
                            index <- JR.send(newStringBuffer, "jm_length_0")
                            JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, end2, JR.length(replace)))
                            replace <- JR.toString(newStringBuffer)
                        }
                    }
                    totalNumberOfReplaces <- JR.i32(totalNumberOfReplaces + 1)
                    if (total != Integer.jstatic_MIN_VALUE() && totalNumberOfReplaces >= total) {
                        break
                    }
                } else {
                    break
                }
            }
                index2 <- JR.i32(index2 + 1)
            }
        }
        if (totalNumberOfReplaces > 0) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "REPLACE"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Total Number Of Replaces: ", JR.str(totalNumberOfReplaces)), this, this$ALL)
            }
        }
        return(replace)
}
JR.defineMethod(Replace.jclass, "jm_upTo_2", Replace.jvm_upTo_2)

Replace.jvm_line_1 <- function(this, replace) {
        newStringBuffer <- StringMaker.jnew_0()
        totalNumberOfReplaces <- 0
        key <- NULL
        value <- NULL
        keyArray <- JR.send(this$j2seUtil, "jm_getHashMapAsArray_1", this$hashMap)
        size <- JR.alength(keyArray)
        {
            index2 <- 0
            while (index2 < size) {
            key <- JR.aget(keyArray, index2)
            value <- JR.send(this$hashMap, "jm_get_1", key)
            index <- 0
            while (index < JR.length(replace)) {
                JR.send(newStringBuffer, "jm_delete_2", 0, JR.send(newStringBuffer, "jm_length_0"))
                begin <- JR.indexOf(replace, key, index)
                if (begin != JR.i32(-1)) {
                    JR.println(JR.str(this$FOUND_KEY))
                    end <- JR.i32(JR.indexOf(replace, 10, JR.i32(begin + JR.length(key))) + 1)
                    if (end >= 0) {
                        JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, 0, begin))
                        index <- JR.send(newStringBuffer, "jm_length_0")
                        JR.send(newStringBuffer, "jm_append_1", JR.substring(replace, end, JR.length(replace)))
                        replace <- JR.toString(newStringBuffer)
                        totalNumberOfReplaces <- JR.i32(totalNumberOfReplaces + 1)
                    }
                } else {
                    break
                }
            }
                index2 <- JR.i32(index2 + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "REPLACE"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Total Number Of Replaces: ", JR.str(totalNumberOfReplaces)), this, this$ALL)
        }
        return(replace)
}
JR.defineMethod(Replace.jclass, "jm_line_1", Replace.jvm_line_1)

Replace.jm_main_1 <- function(args) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            appUrlGlobals <- AppUrlGlobals.jnew_0()
            JR.send(appUrlGlobals, "jm_setWebappPath_1", "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            URLGLOBALS.jm_init_1(appUrlGlobals)
            testString <- "\"super gun\" big tank \"goodgunriflegun"
            replace <- Replace.jnew_2("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
            JR.println(JR.str(JR.concat("Old String: ", JR.str(testString))))
            testString <- JR.send(replace, "jm_all_1", testString)
            JR.println(JR.str(JR.concat("New String: ", JR.str(testString))))
            replaceCat <- Replace.jnew_2("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", JR.get(stringUtil, "EMPTY_STRING"))
            testString <- JR.send(replaceCat, "jm_all_1", testString)
            JR.println(JR.str(JR.concat("New String: ", JR.str(testString))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}



