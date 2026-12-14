"""
This script generates the .yml files containing secrets for the lab to work with kubernetes to make it easy to rotate secrets
The values of the secrets can be found in the .env file. Placeholders are replaced with actual concrete values of the .env file.
"""

from string import Template
import os

