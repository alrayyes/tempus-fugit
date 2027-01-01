# [1.2.0](https://github.com/alrayyes/tempus-fugit/compare/v1.1.0...v1.2.0) (2026-08-22)


### Features

* add Playwright journey tests with axe-core accessibility scans ([#20](https://github.com/alrayyes/tempus-fugit/issues/20)) ([4eb33f6](https://github.com/alrayyes/tempus-fugit/commit/4eb33f6df909de5550cfc44e7f629ec6d7b847c0))

# [1.1.0](https://github.com/alrayyes/tempus-fugit/compare/v1.0.0...v1.1.0) (2026-08-22)


### Bug Fixes

* **ci:** push the release commit with a bypass-listed PAT, not GITHUB_TOKEN ([#19](https://github.com/alrayyes/tempus-fugit/issues/19)) ([7d59a0a](https://github.com/alrayyes/tempus-fugit/commit/7d59a0a221b49e7d3c7728c6e89937acfa204867)), closes [#18](https://github.com/alrayyes/tempus-fugit/issues/18)


### Features

* add humans.txt ([#18](https://github.com/alrayyes/tempus-fugit/issues/18)) ([6cc5537](https://github.com/alrayyes/tempus-fugit/commit/6cc553786fdd26baba1413cfc788d4b461307b17))

# 1.0.0 (2026-08-16)


### Bug Fixes

* **ci:** mark the workspace safe before the release job runs git ([4f866af](https://github.com/alrayyes/tempus-fugit/commit/4f866af3269758e5721ced5afcbba8bdb517b591))
* **ci:** the commits job needs the same safe.directory fix ([0b0960a](https://github.com/alrayyes/tempus-fugit/commit/0b0960abcf9322e5d9445f824fcd73f0280db3fd))

# Changelog

## [1.6.9](https://github.com/alrayyes/tempus-fugit/compare/v1.6.8...v1.6.9) (2027-01-01)


### Bug Fixes

* **ci:** merge Dependabot pull requests with RELEASE_TOKEN ([#297](https://github.com/alrayyes/tempus-fugit/issues/297)) ([09bf30e](https://github.com/alrayyes/tempus-fugit/commit/09bf30eaac6eac677c9221939101d70c0ceeb1fa))

## [1.6.8](https://github.com/alrayyes/tempus-fugit/compare/v1.6.7...v1.6.8) (2026-12-20)


### Bug Fixes

* pass hadolint 2.16.1 ([#281](https://github.com/alrayyes/tempus-fugit/issues/281)) ([687f709](https://github.com/alrayyes/tempus-fugit/commit/687f7095d43f56e583359e04571b777a1d3b007c))

## [1.6.7](https://github.com/alrayyes/tempus-fugit/compare/v1.6.6...v1.6.7) (2026-12-20)


### Bug Fixes

* link the 404 page back to the front page ([#262](https://github.com/alrayyes/tempus-fugit/issues/262)) ([b97cea6](https://github.com/alrayyes/tempus-fugit/commit/b97cea682b9260492f8e8f9bafee8592bd60e5a8))
* **reports:** fix the coverage and lighthouse pages ([#263](https://github.com/alrayyes/tempus-fugit/issues/263)) ([063a362](https://github.com/alrayyes/tempus-fugit/commit/063a3620febc48c458cb2eca0df67561b3e4d67c))

## [1.6.6](https://github.com/alrayyes/tempus-fugit/compare/v1.6.5...v1.6.6) (2026-12-06)


### Bug Fixes

* **ci:** name the Pages artifact per attempt so a re-run can deploy ([#233](https://github.com/alrayyes/tempus-fugit/issues/233)) ([436ea87](https://github.com/alrayyes/tempus-fugit/commit/436ea87432993f60cbbe84bbd94eafa71fe9c116))

## [1.6.5](https://github.com/alrayyes/tempus-fugit/compare/v1.6.4...v1.6.5) (2026-10-25)


### Bug Fixes

* **lint:** leave Markdown formatting to Prettier ([#173](https://github.com/alrayyes/tempus-fugit/issues/173)) ([7e998b0](https://github.com/alrayyes/tempus-fugit/commit/7e998b06d5e0c84be37dd0a6e14352121b77108f)), closes [#172](https://github.com/alrayyes/tempus-fugit/issues/172)

## [1.6.4](https://github.com/alrayyes/tempus-fugit/compare/v1.6.3...v1.6.4) (2026-10-16)


### Bug Fixes

* **deps:** override tmp and uuid ([#152](https://github.com/alrayyes/tempus-fugit/issues/152)) ([41f37a0](https://github.com/alrayyes/tempus-fugit/commit/41f37a07913913e82a6bd5465e31e226790ab9ef))

## [1.6.3](https://github.com/alrayyes/tempus-fugit/compare/v1.6.2...v1.6.3) (2026-10-16)


### Bug Fixes

* **ci:** re-run release-auto-merge when the label lands ([#144](https://github.com/alrayyes/tempus-fugit/issues/144)) ([702f9f2](https://github.com/alrayyes/tempus-fugit/commit/702f9f268d88041ff123ef1100aaf8c0c3bc2bb0))

## [1.6.2](https://github.com/alrayyes/tempus-fugit/compare/v1.6.1...v1.6.2) (2026-10-10)


### Performance Improvements

* preload the web font ([#131](https://github.com/alrayyes/tempus-fugit/issues/131)) ([497c341](https://github.com/alrayyes/tempus-fugit/commit/497c3418f3328feb20b0962c085b58383c0abbeb)), closes [#130](https://github.com/alrayyes/tempus-fugit/issues/130)

## [1.6.1](https://github.com/alrayyes/tempus-fugit/compare/v1.6.0...v1.6.1) (2026-10-09)


### Performance Improvements

* revalidate html instead of leaving it uncached ([#127](https://github.com/alrayyes/tempus-fugit/issues/127)) ([3f054bf](https://github.com/alrayyes/tempus-fugit/commit/3f054bfeb4fefacb15405b55fb31350f44be2220)), closes [#117](https://github.com/alrayyes/tempus-fugit/issues/117)

## [1.6.0](https://github.com/alrayyes/tempus-fugit/compare/v1.5.3...v1.6.0) (2026-10-09)


### Features

* **ci:** publish test, coverage and Lighthouse reports to Pages ([#122](https://github.com/alrayyes/tempus-fugit/issues/122)) ([1418811](https://github.com/alrayyes/tempus-fugit/commit/1418811214182142f715fe9013694d823912c6f0))

## [1.5.3](https://github.com/alrayyes/tempus-fugit/compare/v1.5.2...v1.5.3) (2026-10-08)


### Performance Improvements

* assert the Lighthouse 13 insights and inline the stylesheet ([#118](https://github.com/alrayyes/tempus-fugit/issues/118)) ([2a96bd4](https://github.com/alrayyes/tempus-fugit/commit/2a96bd4083320daa5b08b453f51c84fa24a07533))

## [1.5.2](https://github.com/alrayyes/tempus-fugit/compare/v1.5.1...v1.5.2) (2026-10-08)


### Bug Fixes

* **deps:** override sharp past GHSA-wq5f-xc86-pv6w ([#114](https://github.com/alrayyes/tempus-fugit/issues/114)) ([584e910](https://github.com/alrayyes/tempus-fugit/commit/584e910e4343cbde95fde0fc47056d8f633c788c))

## [1.5.1](https://github.com/alrayyes/tempus-fugit/compare/v1.5.0...v1.5.1) (2026-10-06)


### Bug Fixes

* **deps:** clear the new devalue and fast-uri advisories ([#109](https://github.com/alrayyes/tempus-fugit/issues/109)) ([9263388](https://github.com/alrayyes/tempus-fugit/commit/926338898b7632ec1d6cab123457057f043d1fce)), closes [#108](https://github.com/alrayyes/tempus-fugit/issues/108)

## [1.5.0](https://github.com/alrayyes/tempus-fugit/compare/v1.4.0...v1.5.0) (2026-09-26)


### Features

* add llms.txt for LLM-facing site discovery ([#91](https://github.com/alrayyes/tempus-fugit/issues/91)) ([0799237](https://github.com/alrayyes/tempus-fugit/commit/079923728d8df993938a2a74e68015c24cabf981)), closes [#90](https://github.com/alrayyes/tempus-fugit/issues/90)

## [1.4.0](https://github.com/alrayyes/tempus-fugit/compare/v1.3.3...v1.4.0) (2026-09-22)


### Features

* lint Tailwind class usage with @shadcn/lint via Oxlint ([#87](https://github.com/alrayyes/tempus-fugit/issues/87)) ([0c8761f](https://github.com/alrayyes/tempus-fugit/commit/0c8761f5b3ba142c1106b471796429fb9b11a3eb))

## [1.3.3](https://github.com/alrayyes/tempus-fugit/compare/v1.3.2...v1.3.3) (2026-09-04)


### Bug Fixes

* **ci:** retry the bun audit network call on transient failure ([#59](https://github.com/alrayyes/tempus-fugit/issues/59)) ([a030781](https://github.com/alrayyes/tempus-fugit/commit/a03078116f7652b5f188523faf8a889652e552da))

## [1.3.2](https://github.com/alrayyes/tempus-fugit/compare/v1.3.1...v1.3.2) (2026-09-02)


### Bug Fixes

* **ci:** give the screenshot job a real token too ([#47](https://github.com/alrayyes/tempus-fugit/issues/47)) ([3287d0c](https://github.com/alrayyes/tempus-fugit/commit/3287d0c0f7fe582a53cb9d2b38c6fb1d76e93419))

## [1.3.1](https://github.com/alrayyes/tempus-fugit/compare/v1.3.0...v1.3.1) (2026-09-02)


### Bug Fixes

* **ci:** install gh in the screenshot job's container ([#44](https://github.com/alrayyes/tempus-fugit/issues/44)) ([78b9b09](https://github.com/alrayyes/tempus-fugit/commit/78b9b09beef163cc612d8d15e93b9615f5aef56a))

## [1.3.0](https://github.com/alrayyes/tempus-fugit/compare/v1.2.0...v1.3.0) (2026-09-02)


### Features

* adopt OpenSpec and backfill specs for shipped capabilities ([#33](https://github.com/alrayyes/tempus-fugit/issues/33)) ([ee4a759](https://github.com/alrayyes/tempus-fugit/commit/ee4a759e6650b83c5b8ffc0c5b33862ba8fe7b96))
* **ci:** migrate releases from semantic-release to release-please ([#37](https://github.com/alrayyes/tempus-fugit/issues/37)) ([794d711](https://github.com/alrayyes/tempus-fugit/commit/794d7112373d5e56394989ab778b9c774bee2c29))


### Bug Fixes

* **ci:** give release-please a real token, not GITHUB_TOKEN ([#41](https://github.com/alrayyes/tempus-fugit/issues/41)) ([4c71c73](https://github.com/alrayyes/tempus-fugit/commit/4c71c73e5df2750cba1bb85a46c67fb5b1da69bf))
* **ci:** publish the version-tagged GHCR image within the release run ([#39](https://github.com/alrayyes/tempus-fugit/issues/39)) ([9fdb762](https://github.com/alrayyes/tempus-fugit/commit/9fdb762e0cd735dfe3e594af660a4a58295685cd))

## 3.2.206 (2025-11-13)

## 3.2.205 (2025-11-10)

## 3.2.204 (2025-11-06)

## 3.2.203 (2025-11-06)

## 3.2.202 (2025-11-01)

## 3.2.201 (2025-10-29)

## 3.2.200 (2025-10-24)

## 3.2.199 (2025-10-23)

## 3.2.198 (2025-10-20)

## 3.2.197 (2025-10-20)

## 3.2.196 (2025-10-13)

## 3.2.195 (2025-10-05)

### Bug Fixes

* **ci:** set proper node manifest digest (fb10a21)
* fix hooks (13bb701)

## 3.2.194 (2025-10-03)

## 3.2.193 (2025-10-03)

## 3.2.192 (2025-10-02)

## 3.2.191 (2025-10-02)

## 3.2.190 (2025-10-02)

## 3.2.189 (2025-10-02)

## 3.2.188 (2025-10-02)

## 3.2.187 (2025-10-01)

## 3.2.186 (2025-09-30)

## 3.2.185 (2025-09-30)

## 3.2.184 (2025-09-29)

## 3.2.183 (2025-09-26)

## 3.2.182 (2025-09-26)

## 3.2.181 (2025-09-25)

## 3.2.180 (2025-09-25)

## 3.2.179 (2025-09-23)

## 3.2.178 (2025-09-23)

## 3.2.177 (2025-09-22)

## 3.2.176 (2025-09-22)

## 3.2.175 (2025-09-22)

## 3.2.174 (2025-09-18)

## 3.2.173 (2025-09-18)

## 3.2.172 (2025-09-17)

## 3.2.171 (2025-09-17)

## 3.2.170 (2025-09-13)

## 3.2.169 (2025-09-12)

## 3.2.168 (2025-09-11)

## 3.2.167 (2025-09-11)

## 3.2.166 (2025-09-11)

## 3.2.165 (2025-09-10)

## 3.2.164 (2025-09-10)

## 3.2.163 (2025-09-10)

## 3.2.162 (2025-09-10)

## 3.2.161 (2025-09-09)

## 3.2.160 (2025-09-09)

## 3.2.159 (2025-09-09)

## 3.2.158 (2025-09-08)

## 3.2.157 (2025-09-08)

## 3.2.156 (2025-09-08)

## 3.2.155 (2025-09-03)

## 3.2.154 (2025-09-01)

## 3.2.153 (2025-08-31)

## 3.2.152 (2025-08-31)

## 3.2.151 (2025-08-31)

## 3.2.150 (2025-08-31)

## 3.2.149 (2025-08-31)

## 3.2.148 (2025-08-30)

## 3.2.147 (2025-08-28)

## 3.2.146 (2025-08-28)

## 3.2.145 (2025-08-25)

## 3.2.144 (2025-08-24)

## 3.2.143 (2025-08-24)

## 3.2.142 (2025-08-23)

## 3.2.141 (2025-08-23)

## 3.2.140 (2025-08-23)

## 3.2.139 (2025-08-19)

## 3.2.138 (2025-08-19)

## 3.2.137 (2025-08-16)

## 3.2.136 (2025-08-16)

## 3.2.135 (2025-08-15)

## 3.2.134 (2025-08-15)

## 3.2.133 (2025-08-15)

## 3.2.132 (2025-08-14)

## 3.2.131 (2025-08-14)

## 3.2.130 (2025-08-14)

## 3.2.129 (2025-08-13)

## 3.2.128 (2025-08-12)

## 3.2.127 (2025-08-12)

## 3.2.126 (2025-08-12)

## 3.2.125 (2025-08-11)

## 3.2.124 (2025-08-11)

## 3.2.123 (2025-08-11)

## 3.2.122 (2025-08-04)

## 3.2.121 (2025-08-03)

## 3.2.120 (2025-08-03)

## 3.2.119 (2025-08-03)

## 3.2.118 (2025-08-03)

## 3.2.117 (2025-08-01)

## 3.2.116 (2025-07-31)

## 3.2.115 (2025-07-31)

## 3.2.114 (2025-07-30)

## 3.2.113 (2025-07-30)

## 3.2.112 (2025-07-29)

## 3.2.111 (2025-07-29)

## 3.2.110 (2025-07-28)

## 3.2.109 (2025-07-28)

## 3.2.108 (2025-07-27)

## 3.2.107 (2025-07-27)

## 3.2.106 (2025-07-25)

## 3.2.105 (2025-07-24)

## 3.2.104 (2025-07-24)

## 3.2.103 (2025-07-24)

## 3.2.102 (2025-07-24)

## 3.2.101 (2025-07-23)

## 3.2.100 (2025-07-23)

## 3.2.99 (2025-07-23)

## 3.2.98 (2025-07-22)

## 3.2.97 (2025-07-22)

## 3.2.96 (2025-07-22)

## 3.2.95 (2025-07-22)

## 3.2.94 (2025-07-20)

## 3.2.93 (2025-07-20)

## 3.2.92 (2025-07-20)

## 3.2.91 (2025-07-20)

## 3.2.90 (2025-07-17)

## 3.2.89 (2025-07-17)

## 3.2.88 (2025-07-16)

## 3.2.87 (2025-07-16)

## 3.2.86 (2025-07-16)

## 3.2.85 (2025-07-16)

## 3.2.84 (2025-07-16)

## 3.2.83 (2025-07-16)

## 3.2.82 (2025-07-16)

## 3.2.81 (2025-07-16)

## 3.2.80 (2025-07-14)

## 3.2.79 (2025-07-14)

## 3.2.78 (2025-07-13)

## 3.2.77 (2025-07-13)

## 3.2.76 (2025-07-13)

## 3.2.75 (2025-07-13)

## 3.2.74 (2025-07-12)

## 3.2.73 (2025-07-12)

## 3.2.72 (2025-07-12)

## 3.2.71 (2025-07-12)

## 3.2.70 (2025-07-11)

## 3.2.69 (2025-07-11)

## 3.2.68 (2025-07-09)

## 3.2.67 (2025-07-09)

## 3.2.66 (2025-07-09)

## 3.2.65 (2025-07-09)

## 3.2.64 (2025-07-09)

## 3.2.63 (2025-07-08)

## 3.2.62 (2025-07-08)

## 3.2.61 (2025-07-08)

## 3.2.60 (2025-07-08)

## 3.2.59 (2025-07-08)

## 3.2.58 (2025-07-08)

## 3.2.57 (2025-07-06)

## 3.2.56 (2025-07-06)

## 3.2.55 (2025-07-04)

## 3.2.54 (2025-07-03)

## 3.2.53 (2025-07-03)

## 3.2.52 (2025-07-03)

## 3.2.51 (2025-07-03)

## 3.2.50 (2025-07-03)

## 3.2.49 (2025-07-02)

## 3.2.48 (2025-07-02)

## 3.2.47 (2025-07-02)

## 3.2.46 (2025-07-02)

## 3.2.45 (2025-07-02)

## 3.2.44 (2025-07-02)

## 3.2.43 (2025-07-01)

## 3.2.42 (2025-06-29)

## 3.2.41 (2025-06-29)

## 3.2.40 (2025-06-29)

## 3.2.39 (2025-06-29)

## 3.2.38 (2025-06-29)

## 3.2.37 (2025-06-27)

## 3.2.36 (2025-06-27)

## 3.2.35 (2025-06-27)

## 3.2.34 (2025-06-27)

## 3.2.33 (2025-06-26)

## 3.2.32 (2025-06-26)

## 3.2.31 (2025-06-26)

## 3.2.30 (2025-06-26)

## 3.2.29 (2025-06-26)

## 3.2.28 (2025-06-26)

## 3.2.27 (2025-06-25)

## 3.2.26 (2025-06-25)

## 3.2.25 (2025-06-25)

## 3.2.24 (2025-06-25)

## 3.2.23 (2025-06-24)

## 3.2.22 (2025-06-24)

## 3.2.21 (2025-06-24)

## 3.2.20 (2025-06-24)

## 3.2.19 (2025-06-23)

## 3.2.18 (2025-06-23)

## 3.2.17 (2025-06-23)

## 3.2.16 (2025-06-23)

## 3.2.15 (2025-06-23)

## 3.2.14 (2025-06-23)

## 3.2.13 (2025-06-22)

## 3.2.12 (2025-06-22)

## 3.2.11 (2025-06-22)

## 3.2.10 (2025-06-21)

## 3.2.9 (2025-06-21)

## 3.2.8 (2025-06-21)

## 3.2.7 (2025-06-21)

## 3.2.6 (2025-06-21)

## 3.2.5 (2025-06-20)

## 3.2.4 (2025-06-20)

## 3.2.3 (2025-06-20)

## 3.2.2 (2025-06-20)

## 3.2.1 (2025-06-19)

## 3.2.0 (2025-06-19)

### Features

* host roboto font (65b249d)
* implement background image (2bc1f68)
* implement eleventy scaffolding (498f9b2)
* implement favicons (933be15)
* implement index & 404 pages (831c8be)
* implement matomo tracking (1f77585)
* implement robots.txt (2841193)
* implement seo meta tags (21aaeb5)
* implement typescript support (6c6b1e3)
* implement umami tracking (b4d7af5)

### Bug Fixes

* **deps:** update dependency @emotion/styled to v11.11.5 (9c8faa3)
* **deps:** update dependency @types/jest to v29.5.12 (11d3084)
* **deps:** update dependency @types/jest to v29.5.13 (3040033)
* **deps:** update dependency @types/jest to v29.5.14 (90f5570)
* **deps:** update dependency @types/react to v18.2.43 (aab03f2)
* **deps:** update dependency @types/react to v18.2.44 (6c32f90)
* **deps:** update dependency @types/react to v18.2.45 (ad64a5d)
* **deps:** update dependency @types/react to v18.2.46 (da8fc26)
* **deps:** update dependency @types/react to v18.2.47 (9b4bc90)
* **deps:** update dependency @types/react to v18.2.48 (029e166)
* **deps:** update dependency @types/react to v18.2.51 (9dc95fb)
* **deps:** update dependency @types/react to v18.2.52 (5b03716)
* **deps:** update dependency @types/react to v18.2.53 (401feb1)
* **deps:** update dependency @types/react to v18.2.54 (0d510ca)
* **deps:** update dependency @types/react to v18.2.55 (71c1786)
* **deps:** update dependency @types/react to v18.2.56 (c962f51)
* **deps:** update dependency @types/react to v18.2.57 (be1e6df)
* **deps:** update dependency @types/react to v18.2.58 (8234702)
* **deps:** update dependency @types/react to v18.2.59 (f4366a2)
* **deps:** update dependency @types/react to v18.2.60 (c776edf)
* **deps:** update dependency @types/react to v18.2.61 (1a00293)
* **deps:** update dependency @types/react to v18.2.62 (6935c2a)
* **deps:** update dependency @types/react to v18.2.63 (35e7f40)
* **deps:** update dependency @types/react to v18.2.64 (5c00c8b)
* **deps:** update dependency @types/react to v18.2.65 (3734499)
* **deps:** update dependency @types/react to v18.2.66 (0235edc)
* **deps:** update dependency @types/react to v18.2.67 (2c47374)
* **deps:** update dependency @types/react to v18.2.68 (8125fde)
* **deps:** update dependency @types/react to v18.2.69 (544b904)
* **deps:** update dependency @types/react to v18.2.70 (2898047)
* **deps:** update dependency @types/react to v18.2.71 (0fea1a5)
* **deps:** update dependency @types/react to v18.2.72 (1e16944)
* **deps:** update dependency @types/react to v18.2.73 (36999f7)
* **deps:** update dependency @types/react to v18.2.74 (4617fa0)
* **deps:** update dependency @types/react to v18.2.75 (af1b87b)
* **deps:** update dependency @types/react to v18.2.76 (027c0cc)
* **deps:** update dependency @types/react to v18.2.77 (13d7ebb)
* **deps:** update dependency @types/react to v18.2.78 (6a8b4c1)
* **deps:** update dependency @types/react to v18.2.79 (d224f6b)
* **deps:** update dependency @types/react to v18.3.0 (ce9b6db)
* **deps:** update dependency @types/react to v18.3.1 (6c6ba5a)
* **deps:** update dependency @types/react to v18.3.10 (81de91c)
* **deps:** update dependency @types/react to v18.3.11 (12b5dc3)
* **deps:** update dependency @types/react to v18.3.12 (00fe51e)
* **deps:** update dependency @types/react to v18.3.13 (edddbc3)
* **deps:** update dependency @types/react to v18.3.14 (e410cfa)
* **deps:** update dependency @types/react to v18.3.15 (abe874d)
* **deps:** update dependency @types/react to v18.3.16 (1069660)
* **deps:** update dependency @types/react to v18.3.17 (107a2d4)
* **deps:** update dependency @types/react to v18.3.18 (fffc8d1)
* **deps:** update dependency @types/react to v18.3.19 (d5ffa80)
* **deps:** update dependency @types/react to v18.3.2 (fa5de7d)
* **deps:** update dependency @types/react to v18.3.20 (4eae232)
* **deps:** update dependency @types/react to v18.3.21 (08b1286)
* **deps:** update dependency @types/react to v18.3.3 (365fa9a)
* **deps:** update dependency @types/react to v18.3.4 (306573a)
* **deps:** update dependency @types/react to v18.3.5 (0011084)
* **deps:** update dependency @types/react to v18.3.6 (3338b7e)
* **deps:** update dependency @types/react to v18.3.7 (78aba7b)
* **deps:** update dependency @types/react to v18.3.8 (4a2eceb)
* **deps:** update dependency @types/react to v18.3.9 (d6907a8)
* **deps:** update dependency @types/react-test-renderer to v18.3.0 (a87ef18)
* **deps:** update dependency @types/react-test-renderer to v19 (d5f41f0)
* **deps:** update dependency @types/react-test-renderer to v19.1.0 (1ea857f)
* **deps:** update dependency gatsby to v5.13.1 (dfd6dec)
* **deps:** update dependency gatsby to v5.13.5 (c88cfa3)
* **deps:** update dependency gatsby to v5.13.6 (12c0101)
* **deps:** update dependency gatsby to v5.13.7 (2eb8b78)
* **deps:** update dependency gatsby to v5.14.1 (0ea0afe)
* **deps:** update dependency gatsby to v5.14.2 (e79b607)
* **deps:** update dependency gatsby to v5.14.3 (465775b)
* **deps:** update dependency gatsby-plugin-matomo to v0.16.3 (ccc8975)
* **deps:** update dependency gatsby-plugin-matomo to v0.17.0 (a55ec6e)
* **deps:** update dependency gatsby-plugin-offline to v6.13.3 (812c7c9)
* **deps:** update dependency tailwindcss to v3.3.7 (0cf7345)
* **deps:** update dependency tailwindcss to v3.4.0 (ebabf84)
* **deps:** update dependency tailwindcss to v3.4.1 (83ac6a7)
* **deps:** update dependency tailwindcss to v3.4.10 (fd60740)
* **deps:** update dependency tailwindcss to v3.4.11 (975ec6f)
* **deps:** update dependency tailwindcss to v3.4.12 (176d7c4)
* **deps:** update dependency tailwindcss to v3.4.13 (8de8512)
* **deps:** update dependency tailwindcss to v3.4.14 (90cff2e)
* **deps:** update dependency tailwindcss to v3.4.15 (4e9d5f5)
* **deps:** update dependency tailwindcss to v3.4.16 (556e4cf)
* **deps:** update dependency tailwindcss to v3.4.17 (9decc05)
* **deps:** update dependency tailwindcss to v3.4.2 (bf6c711)
* **deps:** update dependency tailwindcss to v3.4.3 (7bec779)
* **deps:** update dependency tailwindcss to v3.4.4 (b0b8967)
* **deps:** update dependency tailwindcss to v3.4.5 (022660a)
* **deps:** update dependency tailwindcss to v3.4.6 (9f05a40)
* **deps:** update dependency tailwindcss to v3.4.7 (46fd256)
* **deps:** update dependency tailwindcss to v3.4.8 (7a3c2c3)
* **deps:** update dependency tailwindcss to v3.4.9 (4eade76)
* **deps:** update dependency twin.macro to v3.4.1 (a48f0b8)
* **deps:** update gatsby monorepo (fcb2b65)
* **deps:** update gatsby monorepo (1ca26d6)
* **deps:** update gatsby monorepo (d2ab086)
* **deps:** update gatsby monorepo (1852448)
* **deps:** update react monorepo to v18.3.0 (6a228e3)
* **deps:** update react monorepo to v18.3.1 (9201561)
* eleventy now builds properly in pipeline (a4e71c7)
* fix fallback matomo url (ad6baa9)
* ignore node for now (eaf23f9)
* inject title from index page (1ba3b79)
* move error page to expected 404.html (d9889b7)
* set eleventy version to 3.0.0 for now to solve build issue (35788e4)
* set eleventy version to 3.0.0 for now to solve build issue (3317483)
* show compiled css in compiled html (7824f8f)
* update nginx config to support 404 page (549e76d)

## 3.1.0 (2023-12-09)

### Features

- **build:** set latest build settings from andthensome homepage (e783db4)
- install release-it (191f716)

### Bug Fixes

- **ci:** fix coverage report syntax (e7cd75f)
- **ci:** fix test command (a9ca44a)
- **deps:** update dependency gatsby to v5.12.10 (d8f4d7a)
- **deps:** update dependency gatsby to v5.12.11 (656301b)

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

### 3.0.14 (2023-11-09)

### 3.0.13 (2023-11-09)

### Bug Fixes

- **deps:** update dependency @emotion/react to v11.11.1 (d261078)
- remove expiration date for coverage reports (c3d1152)
- revert gitlab urls as i do not really care (c8a4003)
