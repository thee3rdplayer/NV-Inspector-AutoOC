# **NVIDIA Inspector Auto OC – Quick Config Guide**

Guide for safely tweaking GPU overclock offsets and Task Scheduler triggers.

---

## **1. GPU Offsets**

**`apply-oc.bat` example:**

"C:\Programs\NV\Inspector\nvidiaInspector.exe" ^
 -setBaseClockOffset:0,0,135 ^
 -setMemoryClockOffset:0,0,526 ^
 -setVoltageOffset:0,0,-106250 ^
 -forcePState:0,2

**Core Offset (`-setBaseClockOffset`)**: GPU ID, P-State, MHz offset
**Memory Offset (`-setMemoryClockOffset`)**: same format
**Voltage Offset (`-setVoltageOffset`)**: microvolts (`-106250` = –106.25 mV)

Increment offsets slowly and test stability as you go.

---

## **2. Task Scheduler Triggers**

**`ApplyOC.xml` example:**

<LogonTrigger>
  <Enabled>true</Enabled>
  <Delay>PT5S</Delay>
</LogonTrigger>

**`<Delay>`** → delay after logon (`PT5S` = 5 seconds)
To run at system boot instead of user logon, replace the block with:

<BootTrigger>
  <Enabled>true</Enabled>
</BootTrigger>

**`<RunOnlyIfNetworkAvailable>`** → optional network dependency

---

## **3. Adding Your Windows SID (Required)**

The XML task **must** contain *your* Windows SID.
Your repo should ship the placeholder:

<UserId>REPLACE_WITH_YOUR_SID</UserId>

### **How to get your SID**

Run this in PowerShell:

whoami /user

Copy the SID value and replace the placeholder in your XML before importing it into Task Scheduler.

---

## **4. Safety**

* Back up your GPU settings.
* Do not distribute NVIDIA Inspector binaries.
* Increase offsets slowly; monitor temperature and stability.
* Comment batch and XML files to track changes.
