
The demo is tested using Xilinx Vivado/Vitis 2026.1 and Avnet Microzed 7020

The zynq port submodule is expected at rtos_test/src/external/freertos_ports

To generate XSA file and Vivado project, run:

C:\AMDDesignTools\2026.1\Vivado\bin\vivado.bat -mode batch -source rtos_test_vivado_build.tcl

The script uses board definitions from the local board store.  If you do not have cached locally you can uncomment the refresh and install commands.  The XSA file will be located in the vivado folder.

To generate the ELF file and Vitis project, run:

C:\AMDDesignTools\2026.1\Vitis\bin\vitis.bat -s rtos_test_vitis_build.py

Adjust for operating system or install directory

After that open the IDE and set the workspace to this folder

A bif file is provided for boot image generation, but because it uses absolute paths it will need to be edited

If running the build script a second time, the directory must be git cleaned to remove all generated files.  Close the IDE and run "git clean -ffdx"
