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
# package org.allbinary.media.audio

PlayerQueue.jclass <- JR.newClass("PlayerQueue", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, list = NULL, max = 0), FALSE)
PlayerQueue.jcell_TOTAL <- NULL
PlayerQueue.jclinitDone <- FALSE
PlayerQueue.jclinit <- function() {
    if (!PlayerQueue.jclinitDone) {
        PlayerQueue.jclinitDone <<- TRUE
        PlayerQueue.jcell_TOTAL <<- "Sounds In Queue: "
    }
    invisible(NULL)
}
PlayerQueue.jstatic_TOTAL <- function() { PlayerQueue.jclinit(); PlayerQueue.jcell_TOTAL }
PlayerQueue.jsetstatic_TOTAL <- function(jvalue) { PlayerQueue.jclinit(); PlayerQueue.jcell_TOTAL <<- jvalue; invisible(jvalue) }

PlayerQueue.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

PlayerQueue.jinit_1 <- function(this, max) {
    JObject.jinit_0(this)
    PlayerQueue.jfields(this)
        this$max <- max
    invisible(this)
}
PlayerQueue.jnew_1 <- function(jp1) { this <- JR.newObject(PlayerQueue.jclass); PlayerQueue.jinit_1(this, jp1); this }

PlayerQueue.jvm_add_1 <- function(this, sound) {
        jcaught1 <- tryCatch({
            if (!JR.send(this$list, "jm_contains_1", sound)) {
                JR.send(this$list, "jm_add_1", sound)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_put_3(JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerQueue.jclass, "jm_add_1", PlayerQueue.jvm_add_1)

PlayerQueue.jvm_process_0 <- function(this) {
        sound <- NoSound.jm_getInstance_0()
        jcaught1 <- tryCatch({
            played <- FALSE
            if (JR.send(this$list, "jm_size_0") > 0) {
                sound <- JR.send(this$list, "jm_removeAt_1", 0)
                if (!is.null(sound)) {
                    JR.send(JR.send(sound, "jm_getPlayerP_0"), "jm_start_0")
                }
                while (JR.send(this$list, "jm_size_0") > this$max) {
                    JR.send(this$list, "jm_removeAt_1", 0)
                }
                played <- TRUE
            }
            return(played)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            resource <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (!is.null(sound)) {
                resource <- JR.send(sound, "jm_getResource_0")
            }
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL")), "jm_append_1", resource)), this, JR.get(this$commonStrings, "PROCESS"))
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerQueue.jclass, "jm_process_0", PlayerQueue.jvm_process_0)

PlayerQueue.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(PlayerQueue.jclass, "jm_clear_0", PlayerQueue.jvm_clear_0)

PlayerQueue.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", PlayerQueue.jstatic_TOTAL()), "jm_appendint_1", JR.send(this$list, "jm_size_0"))))
}
JR.defineMethod(PlayerQueue.jclass, "jm_toString_0", PlayerQueue.jvm_toString_0)



