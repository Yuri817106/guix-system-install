;; -*- mode: scheme; -*-
;; This is an operating system configuration template
;; for a "desktop" setup with GNOME and Xfce where the
;; root partition is encrypted with LUKS, and a swap file.

(use-modules (gnu) (gnu system nss) (guix utils) (guix packages))
(use-service-modules desktop sddm xorg ssh networking)
(use-package-modules gnome fonts vim terminals kde-utils gnuzilla
                     version-control package-management)

(operating-system
  (host-name "guix-btw")
  (timezone "Asia/Taipei")
  (locale "zh_TW.utf8")

  ;; Use the UEFI variant of GRUB with the EFI System
  ;; Partition mounted on /boot/efi.
  (bootloader (bootloader-configuration
                (bootloader grub-efi-bootloader)
                (targets '("/boot/efi"))))

  (file-systems (append
                 (list (file-system
                         (device (uuid "c1fc5f8e-bbbb-cccc-be52-163c06a8aa06" 'ext4))
                         (mount-point "/")
                         (type "ext4"))
                       (file-system
                         (device (uuid "1234-ABCD" 'fat))
                         (mount-point "/boot/efi")
                         (type "vfat")))
                 %base-file-systems))

  ;; Create user `bob' with `alice' as its initial password.
  (users (cons (user-account
                (name "username")
                (group "users")
                (supplementary-groups '("wheel" "netdev" "audio" "video")))
               %base-user-accounts))

  ;; This is where we specify system-wide packages.
  (packages (append (list
                     ;; fonts
                     font-google-noto
                     font-google-noto-sans-cjk
                     ;; browser
                     icecat
                     ;; terminal
                     foot
                     ;; utils
                     vim
                     kate
                     stow
                     git)
                    %base-packages))

  (services (append (list (service plasma-desktop-service-type)
                          (service openssh-service-type))
                    %desktop-services)))
