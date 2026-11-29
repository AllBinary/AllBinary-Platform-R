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
# package org.allbinary.game.ag.life

Life.jclass <- JR.newClass("Life", function() JObject.jclass, function() list(LifeInterface.jclass),
    list(lives = 0, startLives = 0, maxlives = 0), FALSE)
Life.jcell_NO_LIFE <- NULL
Life.jclinitDone <- FALSE
Life.jclinit <- function() {
    if (!Life.jclinitDone) {
        Life.jclinitDone <<- TRUE
        Life.jcell_NO_LIFE <<- Life.jm_createLife_0()
    }
    invisible(NULL)
}
Life.jstatic_NO_LIFE <- function() { Life.jclinit(); Life.jcell_NO_LIFE }
Life.jsetstatic_NO_LIFE <- function(jvalue) { Life.jclinit(); Life.jcell_NO_LIFE <<- jvalue; invisible(jvalue) }

Life.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Life.jinit_2 <- function(this, lives, maxlives) {
    JObject.jinit_0(this)
    Life.jfields(this)
        this$maxlives <- maxlives
        if (lives > this$maxlives) {
            JR.throw(Exception.jnew_1("To Many Lives"))
        }
        this$lives <- lives
        this$startLives <- lives
    invisible(this)
}
Life.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Life.jclass); Life.jinit_2(this, jp1, jp2); this }

Life.jm_createLife_0 <- function() {
        jcaught1 <- tryCatch({
            return(Life.jnew_2(JR.i16(0), JR.i16(0)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

Life.jvm_get_0 <- function(this) {
        return(this$lives)
}
JR.defineMethod(Life.jclass, "jm_get_0", Life.jvm_get_0)

Life.jvm_set_1 <- function(this, lives) {
        this$lives <- lives
}
JR.defineMethod(Life.jclass, "jm_set_1", Life.jvm_set_1)

Life.jvm_reset_0 <- function(this) {
        this$lives <- this$startLives
}
JR.defineMethod(Life.jclass, "jm_reset_0", Life.jvm_reset_0)

Life.jvm_add_1 <- function(this, lives) {
        if (!JR.send(this, "jm_reachedLimit_0")) {
            if (JR.i32(this$lives + lives) <= JR.send(this, "jm_getMaxlives_0")) {
                this$lives <- JR.i16((JR.i32(this$lives + lives)))
            } else {
                this$lives <- JR.send(this, "jm_getMaxlives_0")
            }
        }
}
JR.defineMethod(Life.jclass, "jm_add_1", Life.jvm_add_1)

Life.jvm_isAlive_0 <- function(this) {
        if (this$lives <= 0) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(Life.jclass, "jm_isAlive_0", Life.jvm_isAlive_0)

Life.jvm_getMaxlives_0 <- function(this) {
        return(this$maxlives)
}
JR.defineMethod(Life.jclass, "jm_getMaxlives_0", Life.jvm_getMaxlives_0)

Life.jvm_reachedLimit_0 <- function(this) {
        if (this$lives > this$maxlives || this$lives < 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(Life.jclass, "jm_reachedLimit_0", Life.jvm_reachedLimit_0)

Life.jvm_deaths_1 <- function(this, lives) {
        if (!JR.send(this, "jm_reachedLimit_0")) {
            if (JR.i32(this$lives - lives) >= 0) {
                this$lives <- JR.i16((JR.i32(this$lives - lives)))
            } else {
                this$lives <- 0
            }
        }
}
JR.defineMethod(Life.jclass, "jm_deaths_1", Life.jvm_deaths_1)

Life.jvm_getStartLives_0 <- function(this) {
        return(this$startLives)
}
JR.defineMethod(Life.jclass, "jm_getStartLives_0", Life.jvm_getStartLives_0)

Life.jvm_setStartLives_1 <- function(this, startLives) {
        this$startLives <- startLives
}
JR.defineMethod(Life.jclass, "jm_setStartLives_1", Life.jvm_setStartLives_1)



