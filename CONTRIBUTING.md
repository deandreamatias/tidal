# Contributing

Thank you for considering and taking the time to contribute to this project!

When contributing to this repository, please first discuss the change you wish to make via issue, email, or any other method with collaborators of this repository before making a change.

Please note we have a [code of conduct](https://github.com/deandreamatias/tidal/blob/main/CODE_OF_CONDUCT.md), please follow it in all your interactions with the project.

## How to Contribute

First setup repository to contribute

If you already setup repository, take a look at the issues and take a stab at them. We'll try to make the issue as verbose as possible, so it is easy for you to help. When you're done, create a [Pull Request](https://github.com/deandreamatias/tidal/compare).

You don't need to code to help us. If you have a suggestion of a feature, see a bug or a thing that should be improved, [open an issue](https://github.com/deandreamatias/tidal/issues/new/choose) on Github.

## Setup development environment

### Copy repository

- Fork `https://github.com/deandreamatias/tidal` into your own GitHub account. If you already have a fork and moving to a new computer, make sure you update you fork.
- If you haven't configured your machine with an SSH key that's known to github, then
  follow [GitHub's directions](https://help.github.com/articles/generating-ssh-keys/)
  to generate an SSH key.
- Clone your forked repo on your local development machine: `git clone git@github.com:<your_name_here>/tidal.git`
- Add an upstream to the original repo, so that fetch from the master repository and not your clone: `git remote add upstream git@github.com/deandreamatias/tidal.git`

### Running the example project

- Run the example: `dart run --define=TIDAL_CLIENT_ID=$TIDAL_CLIENT_ID --define=TIDAL_CLIENT_SECRET=$TIDAL_CLIENT_SECRET example/example.dart`
where `$TIDAL_CLIENT_ID` and `$TIDAL_CLIENT_SECRET` are your Tidal API credentials. You can get them from [Tidal's developer portal](https://developer.tidal.com/).

## Implement code

### Requirements

- Always follow [OpenAPI endpoint definition](https://tidal-music.github.io/tidal-api-reference/tidal-api-oas.json) ([UI](https://tidal-music.github.io/tidal-api-reference/?accessTier=THIRD_PARTY#/)) for any endpoint or model implementation. Add tests to verify the implementation is correct and matches the OpenAPI definition
- Always follow [Tidal API documentation](https://developer.tidal.com/documentation/api-sdk/api-sdk-overview)
- Follow TIDAL [Developer terms](https://developer.tidal.com/documentation/guidelines/guidelines-developer-terms) and [guidelines](https://developer.tidal.com/documentation/guidelines/guidelines-developer-guidelines)
- Recommended: Follow existent logic from other SDKs:
  - [Web SDK](https://github.com/tidal-music/tidal-sdk-web)
  - [Android SDK](https://github.com/tidal-music/tidal-sdk-android)
  - [iOS SDK](https://github.com/tidal-music/tidal-sdk-ios)

### Enhancement (new feature or request)

- Implement code
- Implement unit tests
- Add example
- Test example
- Update documentation

### Bug

- Fix bug
- Update and/or add unit tests to verify fixed behaviour
- Verify if bug is fixed all package compatible platforms

## Make a pull request

We really appreciate contributions via GitHub pull requests. To contribute take the following steps:

- Make sure you are up to date with the latest code on the main:
  - `git fetch upstream`
  - `git checkout upstream/main -b <name_of_your_branch>`
- Apply your changes
- Verify your local changes and fix all suggestions:
  - Check formatting: `dart format .`
  - Run static analyses: `dart analyze`
  - Run tests: `dart test`
- Commit your changes: `git commit -am "<your informative commit message>"`
- Push changes to your fork: `git push origin <name_of_your_branch>`
- Open a pull request and fill template

 Please make sure you solved all warnings and errors reported by the static code analyses and that you fill in the full pull request template. Failing to do so will result in us asking you to fix it.
