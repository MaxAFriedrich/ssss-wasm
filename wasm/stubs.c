#include <sys/mman.h>

int mlockall(int flags) { (void)flags; return 0; }

extern int optind;

void ssss_reset_getopt(void) { optind = 0; }
