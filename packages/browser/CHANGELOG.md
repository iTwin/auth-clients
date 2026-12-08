# Change Log - @itwin/browser-authorization

<!-- This log was last generated on Tue, 08 Dec 2026 19:47:04 GMT and should not be manually modified. -->

<!-- Start content -->

## 2.0.5

Tue, 08 Dec 2026 19:47:04 GMT

### Patches

- Version-only release to configure npm trusted publishing (33036725+wgoehrig@users.noreply.github.com)

## 2.0.4

Mon, 24 Aug 2026 17:27:26 GMT

### Patches

-  (anmolshres98@users.noreply.github.com)

## 2.0.3

Tue, 23 Jun 2026 16:38:48 GMT

### Patches

- Bump vite devDependency to ^6.4.3 to resolve high-severity audit findings (server.fs.deny bypass, launch-editor NTLMv2 disclosure) (HoangNam.Le@bentley.com)
- fix: resolve all pnpm audit vulnerabilities (ben-polinsky@users.noreply.github.com)

## 2.0.2

Mon, 30 Mar 2026 16:53:21 GMT

### Patches

- chore: upgrade all packages to @itwin/eslint-plugin@6 and eslint@9 (50554904+hl662@users.noreply.github.com)

## 2.0.1

Tue, 17 Mar 2026 07:19:34 GMT

### Patches

-   (98940208+GytisCepk@users.noreply.github.com)

## 2.0.0

Wed, 04 Jun 2025 20:44:05 GMT

### Major changes

- Drop support for core v3 and v4 and bump oidc-client-ts to latest major (pankhur94@users.noreply.github.com)

## 1.1.4

Wed, 20 Nov 2024 18:34:06 GMT

### Patches

- Update to @playwright/test 1.48.2 (33036725+wgoehrig@users.noreply.github.com)

## 1.1.3

Tue, 29 Oct 2024 21:49:00 GMT

### Patches

- Fix method name in README.md (GytisCepk@users.noreply.github.com)

## 1.1.2

Tue, 18 Jun 2024 19:11:49 GMT

### Patches

- fix latest sec vulnerabilities; run audit during ci (ben-polinsky@users.noreply.github.com)

## 1.1.1

Wed, 08 May 2024 21:11:26 GMT

### Patches

- clean up redundant types (ben-polinsky@users.noreply.github.com)
- deprecate getImsAuthority and usage of process.env on frontend (ben-polinsky@users.noreply.github.com)

## 1.1.0

Mon, 13 Nov 2023 15:21:13 GMT

### Minor changes

-  (Jake-Screen@users.noreply.github.com)

### Patches

- Update oidc-client-ts to "^2.4.0" from "^2.2.0" (22119573+nick4598@users.noreply.github.com)

## 1.0.1
Tue, 25 Jul 2023 14:33:09 GMT

### Patches

- Upgrade @playwright/test to 1.35.1
- fix dependency version ranges

## 1.0.0
Fri, 05 May 2023 18:56:53 GMT

### Breaking changes

- add core-common as direct dep (types); 1.0 release

### Patches

- Update peer deps to use >= for core-bentley

## 0.9.0
Fri, 14 Apr 2023 21:44:37 GMT

### Minor changes

- Add static BrowserAuthorizationClient.handleSigninCallback method for configless callback

## 0.8.0
Wed, 22 Mar 2023 18:23:21 GMT

### Minor changes

- Consolidate BrowserAuthCallbackHandler into BrowserAuthorizationClient

## 0.7.0
Tue, 14 Mar 2023 20:05:10 GMT

### Minor changes

- Drop support for Node 12, Node 14 and Node 16.

## 0.6.2
Tue, 28 Feb 2023 18:25:46 GMT

### Patches

- fix the fix for passing browser auth redirect state

## 0.6.1
Tue, 28 Feb 2023 16:16:08 GMT

### Patches

- fix broken final redirect

## 0.6.0
Fri, 27 Jan 2023 18:50:06 GMT

### Minor changes

- Update to oidc-client-ts\nAdd new required properties to BrowserAuthorizationCallbackHandlerConfiguration

## 0.5.1
Tue, 25 Jan 2022 15:34:41 GMT

### Patches

- Update core dependencies

## 0.5.0
Mon, 24 Jan 2022 19:35:01 GMT

### Minor changes

- Update to use iTwin.js 3.0 official release

## 0.4.0
Wed, 15 Dec 2021 20:20:04 GMT

### Minor changes

- pin deps to core rc

## 0.3.2
Mon, 29 Nov 2021 22:10:32 GMT

### Patches

- Direct errors within browser callback handling to UnexpectedErrors

## 0.3.1
Mon, 29 Nov 2021 15:30:19 GMT

_Initial release_
