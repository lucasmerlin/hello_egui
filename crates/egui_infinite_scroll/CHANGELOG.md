# Changelog

## 0.13.1

- update Cargo.toml dependencies

## 0.13.0

- Update egui to 0.37 ([#108](https://github.com/lucasmerlin/hello_egui/pull/108))

## 0.12.0

- Update egui to 0.36
- Add release-plz to automate releases ([#105](https://github.com/lucasmerlin/hello_egui/pull/105))

## 0.11.0

- Update egui to 0.35

## 0.10.0

- Make `InfiniteScroll::update` public
- Add `load_more_end` and `load_more_start` methods
- Update egui to 0.34

## 0.9.0

- Update egui to 0.33.0

## 0.8.0

- Update egui to 0.32
- Don't stop on empty list, only stop on empty cursor

## 0.7.0

- Update egui to 0.31

## 0.6.0

- update egui to 0.30

## 0.5.0

- update egui to 0.29

## 0.4.0

- update egui to 0.28

## 0.3.0

- update egui to 0.27
- **breaking**: if you use a start_loader, with egui 0.27
  you will need to disable animations for the ScrollArea, using `ScrollArea::animated`.

  This can be reverted once egui 0.28 is released, which will hopefully include a better
  way to specify scroll animations

## 0.2.1

- expose the virtual_list field of the InfiniteScroll struct, to allow customizing virtual list settings
- fix loading() returning true when the list is completely empty

## 0.2.0

- update egui to 0.26

## 0.1.0

Initial release
