# NVIDIA Inspector Auto OC

This repository provides a ready-to-use batch script and Task Scheduler XML
to apply GPU overclock offsets at logon, similar to MSI Afterburner.

## Usage

1. Place `nvidiaInspector.exe` in `C:\Programs\NV\Inspector\`.  
2. Edit `apply-oc.bat` if needed (core/memory offsets, voltage).  
3. Replace `REPLACE_WITH_YOUR_SID` in `ApplyOC.xml` with your Windows SID  
   (see [docs/config-guide.md](docs/config-guide.md)).  
4. Run `setup.bat` to copy files and import the Task Scheduler XML.  
5. On next logon, your overclock offsets will apply automatically.

## Notes

- Only works on Windows with NVIDIA GPUs.  
- Adjust paths if NVIDIA Inspector is installed elsewhere.  
- Safe commenting in batch or XML is allowed; see  
  **[docs/config-guide.md](docs/config-guide.md)**.  

## Attribution & Legal

- NVIDIA Inspector is property of Orbmu2k.  
- This repository does **not** distribute NVIDIA Inspector binaries.  
- Users are responsible for GPU overclocking safety.  
- Batch scripts and XML are original creations for automation purposes.
