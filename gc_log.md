# GC and Optimization Log

```bash
# /boot/kernels full of old generations: delete old generations, then collect garbage, nh os switch .
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +5
# collect garbage
sudo nix-collect-garbage --delete-older-than 3d
# optimize nix store
sudo nix-store --optimise
# collect **all roots** and optimize
nh clean all --optimise
```

## 2026-05-30 gc
note: hard linking is currently saving 0.0 KiB
3948 store paths deleted, 23.0 GiB freed
## 2026-05-31 optimize
69.6 GiB freed by hard-linking 4319626 files

## 2026-06-21 gc
deleting unused links...
note: hard linking is currently saving 69.0 GiB
2368 store paths deleted, 9.3 GiB freed
## 2026-06-21 optimize
6.2 GiB freed by hard-linking 609918 files

## 2026-08-09 gc older than 30
deleting unused links...
note: hard linking is currently saving 66.1 GiB
21858 store paths deleted, 50.1 GiB freed
## 2026-08-09 optimize
54.3 GiB freed by hard-linking 2639530 files

## 2026-08-17 relay gc and optimize
deleting unused links...
note: hard linking is currently saving -4.0 KiB
1201 store paths deleted, 923.6 MiB freed

830.8 MiB freed by hard-linking 145767 files

total 7.02 GiB -> 5.33 GiB

## 2026-08-30 gc older than 3
deleting unused links...
note: hard linking is currently saving 110.8 GiB
27772 store paths deleted, 79.7 GiB freed
## 2026-08-30 optimize
27.2 GiB freed by hard-linking 1188564 files

## 2026-10-04 gc older than 3
deleting unused links...
note: hard linking is currently saving 128.1 GiB
37751 store paths deleted, 200.2 GiB freed
## 2026-10-04 optimize
43.5 GiB freed by hard-linking 2030308 files

## 2026-10-05 FW13Pro
```sh
sudo nix-collect-garbage --delete-older-than 3d
deleting unused links...
note: hard linking is currently saving -4.0 KiB
9817 store paths deleted, 30.7 GiB freed
sudo nix-store --optimise
8.4 GiB freed by hard-linking 903202 files
```

## 2026-10-23 clean all gc roots
```sh
nh clean all --optimise
# profile-145 to 187, a year's worth? Disk 1.2TB -> 741.3GiB
> Performing garbage collection on the nix store
188360 store paths deleted, 431.3 GiB freed
> Optimising the nix store
19.2 GiB freed by hard-linking 739931 files
```

## 2026-11-01 clean all gc roots
```sh
nh clean all --optimise
> Performing garbage collection on the nix store
15351 store paths deleted, 422.1 GiB freed
> Optimising the nix store
17.8 GiB freed by hard-linking 704532 files
```
## 2026-11-01 FW13Pro
```sh
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +3
nh clean all --optimise
> Performing garbage collection on the nix store
51292 store paths deleted, 71.4 GiB freed
> Optimising the nix store
11.3 GiB freed by hard-linking 774221 files
```

## 2026-11-26 clean all gc roots
```sh
> Performing garbage collection on the nix store
127368 store paths deleted, 269.4 GiB freed
> Optimising the nix store
4.3 GiB freed by hard-linking 576711 files
```

## 2026-12-03 FW13Pro
```sh
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +3
nh clean all --optimise
> Performing garbage collection on the nix store
102072 store paths deleted, 144.6 GiB freed
> Optimising the nix store
2.9 GiB freed by hard-linking 330886 files
```
