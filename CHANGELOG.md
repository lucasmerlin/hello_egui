# Changelog

## 0.15.0

- Fix release-plz after the egui 0.38 update ([#115](https://github.com/lucasmerlin/hello_egui/pull/115))
- Release egui_dnd 0.19.0, egui_animation 0.15.0, hello_egui_utils 0.15.0 ([#114](https://github.com/lucasmerlin/hello_egui/pull/114))
- Update to egui 0.38 ([#113](https://github.com/lucasmerlin/hello_egui/pull/113))

## 0.14.0

- Update egui to 0.37 ([#108](https://github.com/lucasmerlin/hello_egui/pull/108))
- egui_animation: Fix animations broken in scroll areas ([#110](https://github.com/lucasmerlin/hello_egui/pull/110))
- egui_material_icons: Update the Material Symbols font ([#109](https://github.com/lucasmerlin/hello_egui/pull/109))
- egui_material_icons: Remove the `_OUTLINE` icon suffixes, which were confusing and did not work as expected ([#111](https://github.com/lucasmerlin/hello_egui/pull/111))
- egui_router: Add a `tokio` feature, required to use the `async` feature on native

## 0.13.0

- Fix release-plz config for unpublished crates, update release PR description
- Add release-plz to automate releases ([#105](https://github.com/lucasmerlin/hello_egui/pull/105))
- Fix CI
- Update egui to 0.36 and MSRV to 1.95 ([#104](https://github.com/lucasmerlin/hello_egui/pull/104))

## 0.12.0

- Update egui to 0.35
- egui_form: Update garde to 0.23

## 0.11.0

- Update egui to 0.34
- egui_router: Add swipe back gesture, lifecycle events, improved query param handling
- egui_material_icons: Add outline icon variants and DEFLATE compression
- egui_virtual_list: Fix flicker during router animations, fix size mismatch
- egui_infinite_scroll: Make `InfiniteScroll::update` public, add `load_more_end` and `load_more_start`
- egui_animation: Fix `Collapse` clip rect ignoring existing clip rect

## 0.10.0

- Update egui to 0.33.0

## 0.9.0

- update all crates for egui 0.32 support
- many improvements to egui_flex:
  - Fix shrinking items not growing other items in cross size
  - Add `FlexItem` disabled/enabled control methods
  - Simplify egui_flex based on new egui atoms and intrinsic size
  - Fix frame_time debug assert with bevy_egui
- improvements to egui_dnd:
  - Fix current layer transform not applied to dragged item
  - Make `dnd` functions work on any DragDropItem
- improvements to egui_animation:
  - Make animation time editable in egui_animation::Collapse
- improvements to egui_virtual_list:
  - Ensure stable ids in virtual list and properly handle resized rows
- improvements to egui_infinite_scroll:
  - Don't stop on empty list, only stop on empty cursor
- improvements to egui_router:
  - Add history and history_len to egui_router
- Add hello_egui_utils_dev to remove optional eframe dependency from hello_egui

## 0.8.0

- update all crates for egui 0.31 support (thanks to @bircni)

## 0.7.0

- many improvements to egui_flex
- update all crates for egui 0.30 support

## 0.6.0

- update all crates for egui 0.29 support
- introducing [egui_flex](https://crates.io/crates/egui_flex), a subset of flexbox for egui
- introducing [egui_material_icons](https://crates.io/crates/egui_material_icons), material icons for egui

## 0.5.0

- update all crates for egui 0.28 support
- introduce [egui_router](https://crates.io/crates/egui_router), a spa router for egui
- some smaller changes, view individual crate changelogs for more details

## 0.4.2

- fix missing docs

## 0.4.1

- add `egui_form` [crate](https://crates.io/crates/egui_form)

## 0.4.0

- update all crates for egui 0.27 support
- changes to egui_inbox [(changelog)](./crates/egui_inbox/CHANGELOG.md)

## 0.3.0

- update all crates for egui 0.26 support

## 0.2.0

- Removed all crates from the default features, and instead added a new feature `all` that includes all crates
- Updated egui to 0.25, dropping support for older versions
- Added new crates:
    - egui_thumbhash
    - egui_infinite_scroll
    - egui_suspense
