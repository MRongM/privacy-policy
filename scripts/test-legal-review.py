"""Offline tests for the public-page part of the pre-submission gate."""

import runpy
import tempfile
import unittest
from pathlib import Path
from unittest.mock import MagicMock, patch


legal = runpy.run_path(str(Path(__file__).with_name('legal-pages.py')))
review = legal['review_pages']
verify = legal['verify_public']
BASE = legal['SITE'] + '/audioloop/'
PACKAGE = 'com.mrongm.audioloop'


class ReviewTests(unittest.TestCase):
    def test_checks_both_documents_including_translations(self):
        targets = review('audioloop', PACKAGE, BASE + 'disclaimer/')
        for path in ('', 'zh-cn.html', 'disclaimer/', 'disclaimer/ja.html'):
            self.assertIn(BASE + path, targets)
        self.assertTrue(all(url.startswith(BASE) for url in targets))

    def test_wrong_app_terms_and_skipped_existing_disclaimer_block(self):
        for target in ('inline', 'not-required', BASE + 'terms/', BASE, BASE + 'other/disclaimer/'):
            with self.subTest(target=target), self.assertRaises(ValueError):
                review('audioloop', PACKAGE, target)
        with self.assertRaises(ValueError):
            review('audioloop', 'com.example.another', BASE + 'disclaimer/')
        with self.assertRaises(ValueError):
            review('mergelong', 'com.mrongm.mergelong', 'inline')

    def test_no_standalone_page_requires_explicit_decision(self):
        args = ('fixture', 'com.example.fixture')
        base = legal['SITE'] + '/fixture/'
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            folder = root / 'docs/fixture'
            folder.mkdir(parents=True)
            (folder / 'index.html').write_text('<html lang="en"><h1>Privacy Policy</h1>'
                                               '<main><p>com.example.fixture</p></main></html>')
            with patch.dict(review.__globals__, ROOT=root, DOCS=root / 'docs'):
                self.assertIn(base, review(*args, 'inline'))
                for missing in (None, 'N/A', base + 'disclaimer/'):
                    with self.assertRaises(ValueError):
                        review(*args, missing)

    def test_each_run_fetches_again_and_checks_body_and_type(self):
        opener = MagicMock()
        response = opener.open.return_value.__enter__.return_value
        response.status = 200
        response.headers.get_content_type.return_value = 'text/html'
        response.read.side_effect = [b'current', b'old']
        with patch.dict(verify.__globals__, build_opener=lambda *_: opener):
            self.assertEqual(verify((BASE, b'current')), BASE)
            with self.assertRaisesRegex(ValueError, 'differs'):
                verify((BASE, b'current'))
            self.assertEqual(opener.open.call_count, 2)
            for status, mime in [(302, 'text/html'), (200, 'application/pdf'), (404, 'text/html')]:
                response.status = status
                response.headers.get_content_type.return_value = mime
                with self.assertRaisesRegex(ValueError, '200 text/html'):
                    verify((BASE, b'current'))
            opener.open.side_effect = TimeoutError('offline')
            with self.assertRaisesRegex(ValueError, 'unavailable'):
                verify((BASE, b'current'))


if __name__ == '__main__':
    unittest.main()
