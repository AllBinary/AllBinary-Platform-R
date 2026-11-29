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
# package org.allbinary.game.media.graphics.geography.map.racetrack

BasePathFinderGraphVisitor.jclass <- JR.newClass("BasePathFinderGraphVisitor", function() PathFinderGraphVisitorBase.jclass, function() list(),
    list(geographicMapInterface = NULL, edgeMinimum = 0, minPathWeight = 0, maxPathWeight = 0), FALSE)
BasePathFinderGraphVisitor.jclinitDone <- FALSE
BasePathFinderGraphVisitor.jclinit <- function() {
    if (!BasePathFinderGraphVisitor.jclinitDone) {
        BasePathFinderGraphVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasePathFinderGraphVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasePathFinderGraphVisitor.jinit_4 <- function(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
    PathFinderGraphVisitorBase.jinit_0(this)
    BasePathFinderGraphVisitor.jfields(this)
        this$geographicMapInterface <- geographicMapInterface
        this$edgeMinimum <- edgeMinimum
        this$minPathWeight <- minPathWeight
        this$maxPathWeight <- maxPathWeight
    invisible(this)
}
BasePathFinderGraphVisitor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasePathFinderGraphVisitor.jclass); BasePathFinderGraphVisitor.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasePathFinderGraphVisitor.jvm_visit_3 <- function(this, graph, startPathFindingNodeList, endPathFindingNodeList) {
}
JR.defineMethod(BasePathFinderGraphVisitor.jclass, "jm_visit_3", BasePathFinderGraphVisitor.jvm_visit_3)

BasePathFinderGraphVisitor.jvm_fixPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, pathList) {
        {
            index <- JR.i32(JR.send(startPathFindingNodeList, "jm_size_0") - 1)
            while (index >= 0) {
            startPathFindingNode <- JR.send(startPathFindingNodeList, "jm_get_1", index)
            JR.send(pathList, "jm_remove_1", JR.get(startPathFindingNode, "geographicMapCellPosition"))
            JR.send(pathList, "jm_addAt_2", 0, JR.get(startPathFindingNode, "geographicMapCellPosition"))
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(BasePathFinderGraphVisitor.jclass, "jm_fixPath_3", BasePathFinderGraphVisitor.jvm_fixPath_3)

BasePathFinderGraphVisitor.jvm_isValid_1 <- function(this, graphPath) {
        if (JR.send(JR.send(graphPath, "jm_getEdgeList_0"), "jm_size_0") > this$edgeMinimum && JR.send(graphPath, "jm_getWeight_0") < this$maxPathWeight && JR.send(graphPath, "jm_getWeight_0") > this$minPathWeight) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BasePathFinderGraphVisitor.jclass, "jm_isValid_1", BasePathFinderGraphVisitor.jvm_isValid_1)

BasePathFinderGraphVisitor.jvm_getInvalidReason_1 <- function(this, graphPath) {
        stringBuffer <- StringMaker.jnew_0()
        if (JR.send(JR.send(graphPath, "jm_getEdgeList_0"), "jm_size_0") < this$edgeMinimum) {
            JR.send(stringBuffer, "jm_append_1", JR.concat("Ignoring Small: ", JR.str(JR.send(JR.send(graphPath, "jm_getEdgeList_0"), "jm_size_0"))))
        }
        if (JR.send(graphPath, "jm_getWeight_0") <= this$minPathWeight) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(" Low Weighted Path: ", JR.str(JR.send(graphPath, "jm_getWeight_0"))))
        }
        if (JR.send(graphPath, "jm_getWeight_0") >= this$maxPathWeight) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(" To High Weighted Path: ", JR.str(JR.send(graphPath, "jm_getWeight_0"))))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasePathFinderGraphVisitor.jclass, "jm_getInvalidReason_1", BasePathFinderGraphVisitor.jvm_getInvalidReason_1)



