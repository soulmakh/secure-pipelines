import unittest
from stock import available


class StockTest(unittest.TestCase):
    def test_available(self):
        self.assertTrue(available(4, 3))

    def test_insufficient(self):
        self.assertFalse(available(2, 3))

    def test_exact(self):
        self.assertTrue(available(3, 3))

    def test_negative(self):
        with self.assertRaises(ValueError):
            available(4, -1)
