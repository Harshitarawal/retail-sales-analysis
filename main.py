"""
Retail Sales Data Analysis — Entry Point
Run: python main.py
"""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'src'))

# Generate sample data if it doesn't exist
data_path = os.path.join('data', 'retail_sales.csv')
if not os.path.exists(data_path):
    print("⚙️  Generating sample dataset...")
    exec(open(os.path.join('data', 'generate_data.py')).read())

from analysis import main
main()
