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
# package org.allbinary.logic.io.file

AbFileInterface.jclass <- JR.newClass("AbFileInterface", function() NULL, function() list(),
    list(), TRUE)
AbFileInterface.jclinitDone <- FALSE
AbFileInterface.jclinit <- function() {
    if (!AbFileInterface.jclinitDone) {
        AbFileInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(AbFileInterface.jclass, "jm_canRead_0")
JR.declareMethod(AbFileInterface.jclass, "jm_canWrite_0")
JR.declareMethod(AbFileInterface.jclass, "jm_createNewFile_0")
JR.declareMethod(AbFileInterface.jclass, "jm_delete_0")
JR.declareMethod(AbFileInterface.jclass, "jm_deleteOnExit_0")
JR.declareMethod(AbFileInterface.jclass, "jm_exists_0")
JR.declareMethod(AbFileInterface.jclass, "jm_getAbsolutePath_0")
JR.declareMethod(AbFileInterface.jclass, "jm_getCanonicalPath_0")
JR.declareMethod(AbFileInterface.jclass, "jm_getParent_0")
JR.declareMethod(AbFileInterface.jclass, "jm_getPath_0")
JR.declareMethod(AbFileInterface.jclass, "jm_isAbsolute_0")
JR.declareMethod(AbFileInterface.jclass, "jm_isDirectory_0")
JR.declareMethod(AbFileInterface.jclass, "jm_isFile_0")
JR.declareMethod(AbFileInterface.jclass, "jm_isHidden_0")
JR.declareMethod(AbFileInterface.jclass, "jm_lastModified_0")
JR.declareMethod(AbFileInterface.jclass, "jm_length_0")
JR.declareMethod(AbFileInterface.jclass, "jm_list_0")
JR.declareMethod(AbFileInterface.jclass, "jm_listWithFilter_1")
JR.declareMethod(AbFileInterface.jclass, "jm_mkdir_0")
JR.declareMethod(AbFileInterface.jclass, "jm_mkdirs_0")
JR.declareMethod(AbFileInterface.jclass, "jm_setLastModified_1")
JR.declareMethod(AbFileInterface.jclass, "jm_setReadOnly_0")
JR.declareMethod(AbFileInterface.jclass, "jm_toString_0")
JR.declareMethod(AbFileInterface.jclass, "jm_toURI_0")



