"""
A templater script that allows to generate kubernetes configuration files
based on secret and changing values
"""
from pathlib import Path
from string import Template
import argparse
import sys

parser = argparse.ArgumentParser(
                    prog='Templater',
                    description='This program generates files starting from templates by replacing placeholder values with actual values. Template files need to end with ".template". Output file will be saved in the same parent folder of the template, with the same template filename, stripped of the template extension.',
                    epilog='use -h flag to show help message')

parser.add_argument("envfile", type=str, help="path to env file containing the actual values")
parser.add_argument("template", type=str, help="path to template file. Template files should end with '.template'")

args = parser.parse_args()

env_path = Path(args.envfile)

env = {}

with open(env_path) as env_file:
    lines = env_file.readlines()
    for line in lines:
        tokens = line.split("=")
        key = tokens[0].strip().removesuffix('\n')
        value = tokens[1].strip().removesuffix('\n')
        if key in env.keys():
            print(f"Error: key '{key}' found more than once")
            sys.exit(1)
        env[key]=value

if not env:
    print(f"No environment variables found at {args.envfile}")
    sys.exit(1)


template_path = Path(args.template)

if template_path.suffix != ".template":
    print(f"Error: template file '{template_path}' must end with '.template'")
    sys.exit(1)

with open(template_path) as template_file:
    template = template_file.read()
    try:
        rendered = Template(template).substitute(env)
    except KeyError as e:
        print(f"Error: missing value for placeholder '{e.args[0]}' in {template_path}")
        sys.exit(1)
    except ValueError as e:
        print("Error: e")
        print("Continuining")

output_path = template_path.with_suffix("")  # strips the trailing '.template'

with open(output_path, "w") as output_file:
    output_file.write(rendered)

print(f"Generated {output_path}")
