#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/ioctl.h>
#include "func_control.h"
#include "libaxidma.h"          // Local definitions

int main() {
    //set_reset();
    //set_collect_on(1);
    //set_channel(0);
    //set_siganl_source(0);
    //set_samping_mode(0);
    //set_T_sampling(1000);
    set_trigger_cnt(1000);
    //set_internal_trigger(1000, 1000);
    //set_output(1);
    return 0;
}
