import unittest
from main import transpose

class TestMainFunctions(unittest.TestCase):
        
    def test_transpose_1d(self):
        """Test transpose function with 1D list"""
        a = ["a", "b", "c", "d", "e", "f"]
        expected = [['a'], ['b'], ['c'], ['d'], ['e'], ['f']]
        result = transpose(a)
        self.assertEqual(result, expected)
    
    def test_transpose_2d(self):
        """Test transpose function with 2D list"""
        b = [["a", "b", "c"], ["d", "e", "f"]]
        expected = [['a', 'd'], ['b', 'e'], ['c', 'f']]
        result = transpose(b)
        self.assertEqual(result, expected)
        
    def test_transpose_empty(self):
        """Test transpose function with empty list"""
        # Test with empty 2D list
        self.assertEqual(transpose([[]]), [])
    
if __name__ == '__main__':
    unittest.main()