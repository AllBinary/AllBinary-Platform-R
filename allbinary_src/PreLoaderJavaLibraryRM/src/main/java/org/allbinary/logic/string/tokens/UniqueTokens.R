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
# package org.allbinary.logic.string.tokens

UniqueTokens.jclass <- JR.newClass("UniqueTokens", function() JObject.jclass, function() list(),
    list(specialCharacters = NULL), FALSE)
UniqueTokens.jclinitDone <- FALSE
UniqueTokens.jclinit <- function() {
    if (!UniqueTokens.jclinitDone) {
        UniqueTokens.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UniqueTokens.jfields <- function(this) {
    this$specialCharacters <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

UniqueTokens.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UniqueTokens.jfields(this)
        JR.send(this$specialCharacters, "jm_add_1", "!")
        JR.send(this$specialCharacters, "jm_add_1", "@")
        JR.send(this$specialCharacters, "jm_add_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "POUND"))
        JR.send(this$specialCharacters, "jm_add_1", "$")
        JR.send(this$specialCharacters, "jm_add_1", "%")
        JR.send(this$specialCharacters, "jm_add_1", "^")
        JR.send(this$specialCharacters, "jm_add_1", JR.get(CommonSeps.jm_getInstance_0(), "AMPERSAND"))
        JR.send(this$specialCharacters, "jm_add_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR"))
        JR.send(this$specialCharacters, "jm_add_1", "(")
        JR.send(this$specialCharacters, "jm_add_1", ")")
        JR.send(this$specialCharacters, "jm_add_1", "-")
        JR.send(this$specialCharacters, "jm_add_1", "_")
        JR.send(this$specialCharacters, "jm_add_1", "+")
        JR.send(this$specialCharacters, "jm_add_1", "=")
        JR.send(this$specialCharacters, "jm_add_1", "\\")
        JR.send(this$specialCharacters, "jm_add_1", "|")
        JR.send(this$specialCharacters, "jm_add_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
        JR.send(this$specialCharacters, "jm_add_1", ",")
        JR.send(this$specialCharacters, "jm_add_1", "<")
        JR.send(this$specialCharacters, "jm_add_1", ">")
        JR.send(this$specialCharacters, "jm_add_1", "?")
        JR.send(this$specialCharacters, "jm_add_1", "/")
        JR.send(this$specialCharacters, "jm_add_1", "~")
        JR.send(this$specialCharacters, "jm_add_1", "`")
    invisible(this)
}
UniqueTokens.jnew_0 <- function() { this <- JR.newObject(UniqueTokens.jclass); UniqueTokens.jinit_0(this); this }

UniqueTokens.jvm_getWhithoutDashesAndSkipNumberOnlyTokens_1 <- function(this, stringVector) {
        jcaught1 <- tryCatch({
            hashSet <- HashSet.jnew_0()
            index <- 0
            commonSeps <- CommonSeps.jm_getInstance_0()
            while (index < JR.send(stringVector, "jm_size_0")) {
                keywords <- JR.send(stringVector, "jm_get_1", index)
                tokenizer <- Tokenizer.jnew_1(JR.get(commonSeps, "COMMA"))
                keywordVector <- JR.send(tokenizer, "jm_getTokensFromString_2", keywords, BasicArrayListD.jnew_0())
                {
                    forIndex <- 0
                    while (forIndex < JR.send(keywordVector, "jm_size_0")) {
                    cleanString <- JR.send(keywordVector, "jm_get_1", forIndex)
                    cleanString <- JR.trim(cleanString)
                    if (JR.indexOf(cleanString, utf8ToInt("-")) != JR.i32(-1)) {
                        cleanString <- JR.send(Replace.jnew_2("-", JR.get(commonSeps, "SPACE")), "jm_all_1", cleanString)
                    }
                    JR.send(hashSet, "jm_add_1", cleanString)
                    if (JR.indexOf(cleanString, 32) != JR.i32(-1)) {
                        spaceTokenizer <- Tokenizer.jnew_1(JR.get(commonSeps, "SPACE"))
                        subKeywordVector <- JR.send(spaceTokenizer, "jm_getTokensFromString_2", cleanString, BasicArrayListD.jnew_0())
                        {
                            spaceIndex <- 0
                            while (spaceIndex < JR.send(subKeywordVector, "jm_size_0")) {
                            subCleanString <- JR.send(subKeywordVector, "jm_get_1", spaceIndex)
                            if (!JR.send(this, "jm_isSpecialCharacter_1", subCleanString) && !JR.send(this, "jm_numberOnly_1", subCleanString)) {
                                JR.send(hashSet, "jm_add_1", subCleanString)
                            }
                                spaceIndex <- JR.i32(spaceIndex + 1)
                            }
                        }
                    }
                        forIndex <- JR.i32(forIndex + 1)
                    }
                }
                index <- JR.i32(index + 1)
            }
            return(hashSet)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UniqueTokens.jclass, "jm_getWhithoutDashesAndSkipNumberOnlyTokens_1", UniqueTokens.jvm_getWhithoutDashesAndSkipNumberOnlyTokens_1)

UniqueTokens.jvm_numberOnly_1 <- function(this, subCleaningString) {
        jcaught1 <- tryCatch({
            Integer.jm_parseInt_1(subCleaningString)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, NumberFormatException.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UniqueTokens.jclass, "jm_numberOnly_1", UniqueTokens.jvm_numberOnly_1)

UniqueTokens.jvm_isSpecialCharacter_1 <- function(this, subCleaningString) {
        {
            index <- 0
            while (index < JR.send(this$specialCharacters, "jm_size_0")) {
            if (JR.compareTo(subCleaningString, JR.send(this$specialCharacters, "jm_get_1", index)) == 0) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(UniqueTokens.jclass, "jm_isSpecialCharacter_1", UniqueTokens.jvm_isSpecialCharacter_1)



