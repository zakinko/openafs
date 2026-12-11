dnl getmntinfo() takes a struct statvfs ** on NetBSD and a struct statfs **
dnl on the other BSDs and Darwin.  Redeclare it with the statvfs signature;
dnl the compile fails if the system header declares the other one.
AC_DEFUN([OPENAFS_GETMNTINFO_CHECKS],[
AC_CHECK_FUNCS([getmntinfo])
AS_IF([test "x$ac_cv_func_getmntinfo" = "xyes"],
  [AC_MSG_CHECKING([whether getmntinfo takes struct statvfs])
   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <sys/types.h>
#include <sys/statvfs.h>
#include <sys/mount.h>
int getmntinfo(struct statvfs **, int);
]], [[struct statvfs *m; return getmntinfo(&m, MNT_NOWAIT);]])],
     [AC_MSG_RESULT([yes])
      AC_DEFINE([HAVE_GETMNTINFO_STATVFS], [1],
		[Define to 1 if getmntinfo takes a struct statvfs **.])],
     [AC_MSG_RESULT([no])])])
])
