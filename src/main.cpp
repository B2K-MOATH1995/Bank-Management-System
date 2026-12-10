#include <iostream>
#include "clsLoginScreen.h"

int main()

{

    while (clsLoginScreen::ShowLoginScreen())
    {
        // A successful session returns here after logout.
    }

    return 0;
}
