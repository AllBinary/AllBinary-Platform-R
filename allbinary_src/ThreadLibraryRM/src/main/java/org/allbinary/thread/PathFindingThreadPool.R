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
# package org.allbinary.thread

#This is mainly for network communications.
PathFindingThreadPool.jclass <- JR.newClass("PathFindingThreadPool", function() ThreadPool.jclass, function() list(),
    list(), FALSE)
PathFindingThreadPool.jcell_instance <- NULL
PathFindingThreadPool.jclinitDone <- FALSE
PathFindingThreadPool.jclinit <- function() {
    if (!PathFindingThreadPool.jclinitDone) {
        PathFindingThreadPool.jclinitDone <<- TRUE
        PathFindingThreadPool.jcell_instance <<- PathFindingThreadPool.jnew_3("PathFinding", 1, 1)
    }
    invisible(NULL)
}
PathFindingThreadPool.jstatic_instance <- function() { PathFindingThreadPool.jclinit(); PathFindingThreadPool.jcell_instance }
PathFindingThreadPool.jsetstatic_instance <- function(jvalue) { PathFindingThreadPool.jclinit(); PathFindingThreadPool.jcell_instance <<- jvalue; invisible(jvalue) }

PathFindingThreadPool.jfields <- function(this) {
    invisible(NULL)
}

PathFindingThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
        ThreadPool.jinit_3(this, poolName, numThreads, ThreadPool.jstatic_NORMAL_PRIORITY())
        PathFindingThreadPool.jfields(this)
    invisible(this)
}
PathFindingThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PathFindingThreadPool.jclass); PathFindingThreadPool.jinit_3(this, jp1, jp2, jp3); this }

PathFindingThreadPool.jm_getInstance_0 <- function() {
        return(PathFindingThreadPool.jstatic_instance())
}

PathFindingThreadPool.jvm_runTaskWithPriority_1 <- function(this, task) {
        JR.sendSuper(PathFindingThreadPool.jclass, this, "jm_runTaskWithPriority_1", task)
}
JR.defineMethod(PathFindingThreadPool.jclass, "jm_runTaskWithPriority_1", PathFindingThreadPool.jvm_runTaskWithPriority_1)

PathFindingThreadPool.jvm_runTask_1 <- function(this, task) {
        JR.sendSuper(PathFindingThreadPool.jclass, this, "jm_runTask_1", task)
}
JR.defineMethod(PathFindingThreadPool.jclass, "jm_runTask_1", PathFindingThreadPool.jvm_runTask_1)

PathFindingThreadPool.jvm_startTask_1 <- function(this, task) {
}
JR.defineMethod(PathFindingThreadPool.jclass, "jm_startTask_1", PathFindingThreadPool.jvm_startTask_1)

PathFindingThreadPool.jvm_completedTask_1 <- function(this, task) {
}
JR.defineMethod(PathFindingThreadPool.jclass, "jm_completedTask_1", PathFindingThreadPool.jvm_completedTask_1)



