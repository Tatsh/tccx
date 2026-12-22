"""See https://www.sphinx-doc.org/en/master/usage/configuration.html."""

from datetime import datetime, timezone
from operator import itemgetter
from pathlib import Path
import tomllib

with (Path(__file__).parent.parent / 'pyproject.toml').open('rb') as f:
    project_ = tomllib.load(f)['project']
    authors_list, name, version = itemgetter('authors', 'name', 'version')(project_)
authors = [f'{d["name"]} <{d["email"]}>' for d in authors_list]
author = f'{authors_list[0]["name"]} <{authors_list[0]["email"]}>'
copyright = str(datetime.now(timezone.utc).year)  # noqa: A001
project = name
release = f'v{version}'
extensions = ['sphinx.ext.intersphinx', 'sphinx_immaterial']
html_theme = 'sphinx_immaterial'
html_theme_options = {
    'edit_uri': '/tree/master/docs',
    'features': [
        'announce.dismiss',
        'content.action.edit',
        'content.action.view',
        'content.code.copy',
        'content.tabs.link',
        'content.tooltips',
        'navigation.expand',
        'navigation.footer',
        'navigation.sections',
        'navigation.top',
        'search.share',
        'search.suggest',
        'toc.follow',
        'toc.sticky',
    ],
    'font': False,
    'globaltoc_collapse': True,
    'icon': {'edit': 'material/file-edit-outline', 'repo': 'fontawesome/brands/github'},
    'palette': [
        {
            'media': '(prefers-color-scheme)',
            'toggle': {'icon': 'material/brightness-auto', 'name': 'Switch to light mode'},
        },
        {
            'accent': 'light-blue',
            'media': '(prefers-color-scheme: light)',
            'primary': 'teal',
            'scheme': 'default',
            'toggle': {'icon': 'material/lightbulb', 'name': 'Switch to dark mode'},
        },
        {
            'accent': 'blue',
            'media': '(prefers-color-scheme: dark)',
            'primary': 'black',
            'scheme': 'slate',
            'toggle': {'icon': 'material/lightbulb-outline', 'name': 'Switch to system preference'},
        },
    ],
    'repo_name': 'tccx',
    'repo_url': 'https://github.com/Tatsh/tccx',
    'site_url': 'https://tccx.readthedocs.io',
    'toc_title_is_page_title': True,
}
intersphinx_mapping = {'python': ('https://docs.python.org/3', None)}
# Only the CLI reference becomes a man page (`gen-manpage`).
man_pages = [('tcc-preapprove', 'tcc-preapprove', 'pre-approve macOS TCC permissions', authors, 1)]
