# Changelog

## 0.10.1

- update Cargo.toml dependencies

## 0.10.0

- Add a `tokio` feature, required to use the `async` feature on native
- Update egui to 0.37 ([#108](https://github.com/lucasmerlin/hello_egui/pull/108))

## 0.9.0

- Update egui to 0.36
- Add release-plz to automate releases ([#105](https://github.com/lucasmerlin/hello_egui/pull/105))

## 0.8.0

- Add `EguiRouter::replace_url` for in-place URL updates that preserve the history state index
- Fall back to matching by state index alone when the popstate path doesn't match a known entry, recovering from external `history.replaceState` calls
- Update egui to 0.35

## 0.7.0

- Add swipe back gesture
- Add router lifecycle events
- Improved query param handling
- Fix `router.replace` ignoring query params
- Fix navigating back in the browser to a route with query params
- Update egui to 0.34

## 0.6.0

- Update egui to 0.33.0

## 0.5.0

- Update egui to 0.32
- Add history and history_len to egui_router

## 0.4.0

- Update egui to 0.31

## 0.3.0

- Update egui to 0.30

## 0.2.0

- update egui to 0.29
- Parse query parameters and expose them in `Request::query` and `OwnedRequest::query`

## 0.1.2

- Make RouterBuilder public

## 0.1.1

- Added missing documentation

## 0.1.0

- Initial release
