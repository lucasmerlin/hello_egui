# Changelog

## 0.10.0

- Update to egui 0.38 ([#113](https://github.com/lucasmerlin/hello_egui/pull/113))

## 0.9.0

- Update egui to 0.37 ([#108](https://github.com/lucasmerlin/hello_egui/pull/108))

## 0.8.0

- Update egui to 0.36
- Add release-plz to automate releases ([#105](https://github.com/lucasmerlin/hello_egui/pull/105))

## 0.7.0

- Update egui to 0.35

## 0.6.0

- Update egui to 0.34

## 0.5.0

- Update egui to 0.33.0

## 0.4.0

- Update egui to 0.32
- Fix shrinking items not growing other items in cross size
- Add `FlexItem` disabled/enabled control methods
- Simplify egui_flex based on new egui atoms and intrinsic size
- Fix frame_time debug assert with bevy_egui
- Don't freak out during remeasure_widget (allocate last frame's size)

## 0.3.0

- Update egui to 0.31

## 0.2.0

- Update to egui 0.30.0
- Add ways to specify the flex container size, via `Flex::width` and related methods
- Implement `Flex::justify`
- Change `Flex::align_content` default to stretch to match the css flexbox behavior
- Improved textedit flex widget behaviour (once https://github.com/emilk/egui/pull/5275 is merged / released)
- Change the default of Flex::wrap to false
- Change the way the FlexWidget trait works, making it more similar to egui::Widget
- Add lots of tests with egui_kittest
- Remove `FlexAlignContent::Normal` and make `FlexAlignContent::Stretch` the default
- Add `FlexItem::shrink` which allows a single item to shrink
- Add `FlexItem::frame` to customize the frame of a single item
- Add `FlexItem::transform` to set a visual `egui::TSTransform` transform for an item
- Add `FlexItem::frame_builder` to customize the frame of a single item via a closure

## 0.1.1

- Add comment about not all `FlexAlignContent` variants being implemented

## 0.1.0

Initial release
