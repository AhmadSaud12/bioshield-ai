"""
Setup script for BioShield-AI ML package.
"""

from setuptools import setup, find_packages

setup(
    name="bioshield-ml",
    version="0.1.0",
    description="BioShield-AI ML/Analytics service for biosecurity risk assessment",
    packages=find_packages(),
    python_requires=">=3.9",
    install_requires=[
        "numpy>=1.24.0",
        "pandas>=2.0.0",
        "scikit-learn>=1.3.0",
        "xgboost>=1.7.0",
        "networkx>=3.0",
        "joblib>=1.3.0",
    ],
    extras_require={
        "viz": ["matplotlib>=3.7.0", "seaborn>=0.12.0"],
    },
)
