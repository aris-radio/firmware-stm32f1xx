/* 64 KB parts too: the last 2 KB hold the configuration store */
MEMORY
{
  FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 62K
  RAM (xrw)  : ORIGIN = 0x20000000, LENGTH = 20K
}
INCLUDE sections.ld
