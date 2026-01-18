# IP MANAGER ~ hak

Simple Windows batch script to switch IP/DNS profiles.  
Requires admin privileges.

## Profiles

- HOME   Random static IP + Quad9 DNS  
- OFFICE Random static IP + AdGuard DNS  
- DHCP   Auto IPDNS

## Requirements

- Windows 10 (tested)  
- Run the batch file as Administrator

## Usage

1. Download the batch script.  
2. Right-click → Run as Administrator.  
3. Choose the profile from the menu.  
4. Check the `ip-manager.log` in the same folder for assigned IPDNS history.

## Notes

- HOME and OFFICE profiles assign a random IP in the 192.168.1.10–192.168.1.200 range.  
- DHCP profile resets IP and DNS to automatic.  
