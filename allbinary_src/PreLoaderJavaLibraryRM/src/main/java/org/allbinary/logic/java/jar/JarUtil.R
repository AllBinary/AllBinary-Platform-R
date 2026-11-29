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
# package org.allbinary.logic.java.jar

JarUtil.jclass <- JR.newClass("JarUtil", function() JObject.jclass, function() list(),
    list(jarURL = NULL), FALSE)
JarUtil.jclinitDone <- FALSE
JarUtil.jclinit <- function() {
    if (!JarUtil.jclinitDone) {
        JarUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JarUtil.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

JarUtil.jinit_1 <- function(this, jarURL) {
    JObject.jinit_0(this)
    JarUtil.jfields(this)
        this$jarURL <- jarURL
    invisible(this)
}
JarUtil.jnew_1 <- function(jp1) { this <- JR.newObject(JarUtil.jclass); JarUtil.jinit_1(this, jp1); this }

JarUtil.jvm_show_0 <- function(this) {
        cache <- JR.newArray(0, 1024)
        jcaught1 <- tryCatch({
            conn <- JR.send(this$jarURL, "jm_openConnection_0")
            jis <- JarInputStream.jnew_1(JR.send(conn, "jm_getInputStream_0"))
            while (TRUE) {
                entry <- JR.send(jis, "jm_getNextJarEntry_0")
                if (!is.null(entry)) {
                    if (!JR.send(entry, "jm_isDirectory_0")) {
                        offset <- 0
                        i <- 0
                        while (!JR.same(({ jvalue <- JR.send(jis, "jm_read_3", cache, offset, JR.i32(JR.alength(cache) - offset)); i <- jvalue; jvalue }), JR.i32(-1))) {
                            offset <- JR.i32(offset + (i))
                            if (offset >= JR.alength(cache)) {
                                newcache <- JR.newArray(0, JR.i32(JR.alength(cache) + 1024))
                                System.jm_arraycopy_5(cache, 0, newcache, 0, JR.alength(cache))
                                cache <- newcache
                            }
                        }
                        tmp <- JR.newArray(0, offset)
                        System.jm_arraycopy_5(cache, 0, tmp, 0, offset)
                        JR.println(JR.str(JR.send(entry, "jm_getName_0")))
                    }
                } else {
                    break
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                ex <- jcaught1
            JR.println(JR.str(ex), TRUE)
            JR.send(ex, "jm_printStackTrace_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(JarUtil.jclass, "jm_show_0", JarUtil.jvm_show_0)

JarUtil.jm_main_1 <- function(args) {
        JR.send(JarUtil.jnew_1(URL.jnew_1("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")), "jm_show_0")
}



