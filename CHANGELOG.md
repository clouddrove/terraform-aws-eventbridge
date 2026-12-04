# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### :boom: Breaking Changes
- Minimum AWS provider version bumped from `>= 5.80.0` to `>= 6.6.0` (required for `bus_log_config` on `aws_cloudwatch_event_bus`) and minimum Terraform version set to `>= 1.10.0`.
- `var.tags` is now merged into resource tags and the `tags` output (previously declared but unused), which may produce tag diffs for existing callers.
- Removed deprecated `is_enabled` argument on `aws_cloudwatch_event_rule` in favor of `state`.

### :sparkles: Features
- Added configurable event bus options: `bus_name`, `bus_description`, `event_source_name`, `kms_key_identifier`, `bus_dead_letter_arn`, and `bus_log_config`.
- Added EventBridge Global Endpoint support via `create_endpoints` and `endpoints`.
- Added `state` support on rules.

## [1.0.1] - 2022-05-18
### :bug: Bug Fixes
- [`e576df7`](https://github.com/clouddrove/terraform-aws-eventbridge/commit/e576df787ea59aa3e98a4ff363c079e5ca5f65fc) - Fix. versions.

## [0.15.0] - 2021-07-07
### :bug: Bug Fixes
- [`9a4ff36`](https://github.com/clouddrove/terraform-aws-eventbridge/commit/9a4ff3670466491f0aac838f569ba243afb91e7b) - fix tfsec.yml
- [`941fadd`](https://github.com/clouddrove/terraform-aws-eventbridge/commit/941fadd9e1c0f91b2b9a507c86a20d80a469c11a) - update github-action


[0.15.0]: https://github.com/clouddrove/terraform-aws-eventbridge/compare/0.15.0...master
[1.0.1]: https://github.com/clouddrove/terraform-aws-eventbridge/compare/1.0.1...master
