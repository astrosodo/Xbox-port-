#include <stdio.h>
#include <stdlib.h>
#include <input/input.h>
#include <xenos/xenos.h>
#include <console/console.h>
#include <usb/usbmain.h>

int main(void)
{
    xenos_init(VIDEO_MODE_AUTO);
    console_init();
    usb_init();
    usb_do_poll();

    printf("Hello from my Xbox 360 homebrew!\n");

    while (1) {
        usb_do_poll();
    }
    return 0;
}