# Changelog

## 0.13.1

- update Cargo.toml dependencies

## 0.13.0

- Update egui to 0.37 ([#108](https://github.com/lucasmerlin/hello_egui/pull/108))

## 0.12.0

- Add release-plz to automate releases ([#105](https://github.com/lucasmerlin/hello_egui/pull/105))
- Update egui to 0.36 and MSRV to 1.95 ([#104](https://github.com/lucasmerlin/hello_egui/pull/104))

## 0.11.0

- Update egui to 0.35

## 0.10.0

- Fix flicker when in an egui_router animation
- Fix size mismatch
- Remove ugly scroll workaround
- Update egui to 0.34

## 0.9.0

- Update egui to 0.33.0

## 0.8.0

- Update egui to 0.32
- Ensure stable ids in virtual list and properly handle resized rows

## 0.7.0

- Update egui to 0.31

## 0.6.0

- Updated egui to 0.30

## 0.5.0

- Updated egui to 0.29

## 0.4.0

- round `last_width` to prevent flickering due to rounding errors when shown in a moving container
- Updated egui to 0.28

## 0.3.0

- Updated egui to 0.27
- **breaking**: if you use a items_inserted_at_start, with egui 0.27
  you will need to disable animations for the ScrollArea, using `ScrollArea::animated`
  (only available with egui 0.27.2).

  This can be reverted once egui 0.28 is released, which will hopefully include a better
  way to specify scroll animations

## 0.2.0

- Updated egui to 0.26

## 0.1.0

Initial release
