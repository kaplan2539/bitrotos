# bitrot-os

Buildroot configuration(s) for SBCs.

```
  00100      010   00010                        01000                          
   100              010                          010                           
   0010010  0010  0101000   01001000   010000  0000100          101001   00100 
   010  010  100    001      000  100 010  100   010     00010 010  100 001    
   001  001  001    100      010      001  001   100           100  010  00010 
   100  001  010    010 010  000      100  010   010 010       001  001     010
  00010010  01010    01010  00100      010100     01010         001000  010010 
```                                                                                   

## setup

Assuming you're running on Debian/Ubuntu, just run:
```
sudo scripts/install_packags.sh
```


## build

Select your configuration from the files in the `configs` directory, e.g.
`chip_defconfig` and type:

```
make chip_defconfig
make
```


## flash

Put your SBC into flashing mode, then type:

```
output/images/flash.sh
```
