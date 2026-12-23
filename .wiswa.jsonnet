{
  uses_user_defaults: true,
  project_name: 'tccx',
  version: '0.0.5',
  keywords: ['apple', 'ios', 'macos', 'reverse engineering', 'sip', 'tcc'],
  description: "Research on Apple's Transparency, Consent & Control (TCC) system.",
  custom_project_badges: [
    {
      anchor: '[![pages-build-deployment](https://github.com/Tatsh/tccx/actions/workflows/pages/pages-build-deployment/badge.svg)]',
      href: 'https://tatsh.github.io/tccx/',
    },
    {
      anchor: '[![Build](https://github.com/Tatsh/tccx/actions/workflows/release.yml/badge.svg)]',
      href: 'https://github.com/Tatsh/tccx/actions/workflows/release.yml',
    },
    {
      anchor: '[![Tests](https://github.com/Tatsh/tccx/actions/workflows/tests.yml/badge.svg)]',
      href: 'https://github.com/Tatsh/tccx/actions/workflows/tests.yml',
    },
    {
      anchor: '[![Coverage Status](https://coveralls.io/repos/github/Tatsh/tccx/badge.svg?branch=master)]',
      href: 'https://coveralls.io/github/Tatsh/tccx?branch=master',
    },
    {
      anchor: '[![Swift](https://img.shields.io/badge/Swift-5.7-orange?logo=swift&logoColor=white)]',
      href: 'https://swift.org/',
    },
    {
      anchor: '[![Platform: macOS](https://img.shields.io/badge/platform-macOS-lightgrey?logo=apple)]',
      href: 'https://developer.apple.com/macos/',
    },
  ],
  documentation_uri: 'https://tccx.readthedocs.io',
  license: 'MIT',
  project_type: 'docs-only',
  supported_python_versions: ['3.13', '3.14'],
  want_codeql: false,
  citation+: {
    license: 'MIT',
    'repository-code': 'https://github.com/Tatsh/tccx',
    url: 'https://github.com/Tatsh/tccx',
  },
  docs_pyproject+: {
    project+: {
      description: 'Reverse-engineering notes for macOS TCC/SIP and tcc-preapprove, a Swift CLI for TCC pre-approval.',
      keywords: ['macos', 'privacy', 'reverse engineering', 'security', 'sip', 'swift', 'tcc'],
      license: 'MIT',
      readme: 'README.md',
      urls: {
        homepage: 'https://tatsh.github.io/tccx/',
        issues: 'https://github.com/Tatsh/tccx/issues',
        repository: 'https://github.com/Tatsh/tccx',
      },
    },
  },
  cz+: {
    commitizen+: {
      remove_path_prefixes: ['Sources'],
      version_files+: [
        'Package.swift',
        'Sources/tcc-preapprove/Commands.swift',
        'man/tcc-preapprove.1',
      ],
    },
  },
  github+: {
    dependabot+: {
      updates+: [
        {
          cooldown: { 'default-days': 7 },
          directory: '/',
          groups: { swift: { patterns: ['*'] } },
          'package-ecosystem': 'swift',
          schedule: { interval: 'weekly' },
        },
        {
          cooldown: { 'default-days': 7 },
          directory: '/',
          groups: {
            development: { 'dependency-type': 'development' },
            production: { 'dependency-type': 'production' },
          },
          'package-ecosystem': 'uv',
          schedule: { interval: 'weekly' },
        },
      ],
    },
  },
  package_json+: {
    description: 'Reverse-engineering notes for macOS TCC/SIP and tcc-preapprove, a Swift CLI for TCC pre-approval.',
    files: ['LICENSE.txt', 'Package.swift', 'README.md', 'Sources', 'docs'],
    keywords: [
      'command line',
      'macos',
      'privacy',
      'reverse engineering',
      'security',
      'sip',
      'swift',
      'tcc',
    ],
    private: true,
    cspell+: {
      ignorePaths+: ['.build/**', 'TCC.framework/**', 'tcc.rep/**'],
    },
    prettier+: {
      overrides+: [
        {
          files: ['Package.resolved'],
          options: { parser: 'json' },
        },
      ],
    },
    scripts+: {
      build: 'swift build && codesign --force --sign - --entitlements entitlements.xml .build/debug/tcc-preapprove',
      'build:release': 'swift build -c release --arch arm64 --arch x86_64 && codesign --force --sign - --entitlements entitlements.xml .build/apple/Products/Release/tcc-preapprove',
      'gen-manpage': 'uv run sphinx-build --fresh-env --fail-on-warning --builder man --doctree-dir docs/_build/doctrees --define language=en docs man',
      run: 'swift run tcc-preapprove',
      test: 'swift test',
    },
  },
  prettierignore+: [
    // entitlements.xml is an Apple entitlements plist. AMFI's parser (AMFIUnserializeXML) is
    // stricter than XML and rejects Prettier's reformatting (a space in `<true />`, a wrapped
    // DOCTYPE), which makes codesign fail, so it must never be formatted.
    'entitlements.xml',
    '*.swift',
  ],
  gitignore+: [
    '*.framework/',
    '*.xcodeproj',
    '.build/',
    '.swiftpm/',
    '/man/_static/',
    '__pycache__/',
    'DerivedData/',
    'tccutil',
  ],
  vscode+: {
    settings+: {
      '[swift]': {
        'editor.defaultFormatter': 'swiftlang.swift-vscode',
        'editor.tabSize': 4,
      },
      'files.associations'+: {
        'Package.resolved': 'json',
      },
    },
  },
}
