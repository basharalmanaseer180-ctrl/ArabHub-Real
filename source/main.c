#include <stdio.h>
#include <orbis/libkernel.h>

int main(void)
{
    // رسالة بتطلع على شاشة PS4
    printf("ArabHub PS4 - Real App\n");
    printf("Welcome to ArabHub!\n");

    // استنى 5 ثواني عشان تشوفها
    sceKernelUsleep(5000000);

    return 0;
}
