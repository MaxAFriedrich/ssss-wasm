#ifndef _WASM_STUB_TERMIOS_H
#define _WASM_STUB_TERMIOS_H

#define ECHO 0000010
#define TCSANOW 0
#define TCSAFLUSH 1
#define TCSADRAIN 2

#define NCCS 32

struct termios {
    unsigned int c_iflag;
    unsigned int c_oflag;
    unsigned int c_cflag;
    unsigned int c_lflag;
    unsigned char c_cc[NCCS];
};

int tcgetattr(int, struct termios *);
int tcsetattr(int, int, const struct termios *);

#endif
