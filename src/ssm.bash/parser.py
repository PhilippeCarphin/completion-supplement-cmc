#!/usr/bin/env python3

""" Argument definition for ssm to generate autocomplete """

import argparse
import pathlib
import compgen
import os
import sys
import logging

def get_args():
    p = argparse.ArgumentParser(description=__doc__)
    sp = p.add_subparsers()
    p.add_argument("--debug", action='store_true', help="Turn on debug logging")

    # List operations: ssm diffd|invd|listd [<args>]
    diffd = sp.add_parser("diffd", help="Compare two domains and show the differences.")
    invd = sp.add_parser("invd", help="Take an inventory of a domain and return a JSON object.")
    listd = sp.add_parser("listd", help="List packages in a domain")

    # Package management: ssm install|publish|uninstall|unpublish [<args>]
    install = sp.add_parser("install", help="Install package to domain")
    uninstall = sp.add_parser("uninstall", help="Uninstall package from domain.")
    publish = sp.add_parser("publish", help="Publish package to domain.")
    unpublish = sp.add_parser("unpublish", help="Unpublish package from domain.")

    # Domain management: ssm cloned|created|upgraded [<args>]
    cloned = sp.add_parser("cloned", help="Clone one or more existing domains.")
    created = sp.add_parser("created", help="Create a new domain at dompath.")
    upgraded = sp.add_parser("upgraded", help="Upgrade domain to current version.")

    # ssm diffd
    diffd.add_argument("ldomain", type=pathlib.Path, help="Left domain path")
    diffd.add_argument("rdomain", type=pathlib.Path, help="Right domain path")
    diffd.add_argument("--meta",          help="Compare domain meta information.")
    diffd.add_argument("--installed",     help="Compare installed package list.")
    diffd.add_argument("--published",     help="Compare published package list.")
    diffd.add_argument("--debug",         help="Enable debugging.")
    diffd.add_argument("--force",         help="Force operation.")
    diffd.add_argument("--verbose",       help="Enable verbose output.")

    invd.add_argument("-d", type=pathlib.Path, help="The domain to inspect")
    invd.add_argument("--debug",         help="Enable debugging.")
    invd.add_argument("--verbose",       help="Enable verbose output.")

    listd.add_argument("-p",  help="Package name pattern with * and ? wilcard support.")
    listd.add_argument("-pp", help="Platform pattern with * and ? wildcard support.")
    listd.add_argument("--debug",         help="Enable debugging.")
    listd.add_argument("--force",         help="Force operation.")
    listd.add_argument("--verbose",       help="Enable verbose output.")

    install.add_argument("-d", type=pathlib.Path, help="Domain path.")
    install.add_argument("-f", type=pathlib.Path, help="Package file (ending in .ssm).")
    install.add_argument("-p", help="Package name (found in repository or in domain).")
    install.add_argument("-x", help="Package reference for domain and package.")
    install.add_argument("-s", help="Source directory from which to install.")

    install.add_argument("--debug",         help="Enable debugging.")
    install.add_argument("--force",         help="Force operation.")
    install.add_argument("--verbose",       help="Enable verbose output.")
    install.add_argument("--name", help="CSV list of top-lvel object names to import.")
    install.add_argument("-r", help="Repository URL.")
    install.add_argument("--reinstall" , action='store_true',   help="Allow install over existing installation.")
    install.add_argument("--skeleton"  , action='store_true',   help="Install package skeleton (control.json, etc). For use with -p only.")

    uninstall.add_argument("-d", type=pathlib.Path, help="Domain path.")
    uninstall.add_argument("-p", help="Package name (found in repository or in domain).")
    uninstall.add_argument("-x", help="Package reference for domain and package.")
    uninstall.add_argument("--debug",         help="Enable debugging.")
    uninstall.add_argument("--force",         help="Force operation.")
    uninstall.add_argument("--verbose",       help="Enable verbose output.")

    publish.add_argument("-d", type=pathlib.Path, help="Domain path.")
    publish.add_argument("-P", help="Alternate Domain path to publish to.")
    publish.add_argument("-p", help="Package name (found in repository or in domain).")
    publish.add_argument("-pp", help="Platform")
    publish.add_argument("-x", help="Package reference for domain and package.")
    publish.add_argument("--debug",         help="Enable debugging.")
    publish.add_argument("--force",         help="Force operation.")
    publish.add_argument("--verbose",       help="Enable verbose output.")

    unpublish.add_argument("-d", type=pathlib.Path, help="Domain path.")
    unpublish.add_argument("-p", help="Package name (found in repository or in domain).")
    unpublish.add_argument("-pp", help="Platform")
    unpublish.add_argument("-x", help="Package reference for domain and package.")
    unpublish.add_argument("--debug",         help="Enable debugging.")
    unpublish.add_argument("--force",         help="Force operation.")
    unpublish.add_argument("--verbose",       help="Enable verbose output.")

    cloned.add_argument("dstdompath",    type=pathlib.Path, help="Destination domain path.")
    cloned.add_argument("srcdompath",    type=pathlib.Path, help="Source domain path.")
    cloned.add_argument("--installed",     help="Clone installed packages.")
    cloned.add_argument("--published",     help="Clone published packages.")
    cloned.add_argument("--published-src", help="Clone published packages from <srcdompath> rather")
    cloned.add_argument("-L", help="Short label for domain")
    cloned.add_argument("-pp", help="Platform")
    cloned.add_argument("-r", help="Repository URL.")
    cloned.add_argument("--debug",         help="Enable debugging.")
    cloned.add_argument("--force",         help="Force operation.")
    cloned.add_argument("--verbose",       help="Enable verbose output.")

    created.add_argument("-L", help="Short label for domain")
    created.add_argument("-d", type=pathlib.Path, help="Domain path.")
    created.add_argument("-r", help="Repository URL.")
    created.add_argument("--debug",         help="Enable debugging.")
    created.add_argument("--force",         help="Force operation.")
    created.add_argument("--verbose",       help="Enable verbose output.")

    upgraded.add_argument("-d", type=pathlib.Path, help="Domain path.")
    upgraded.add_argument("-c",             help="Component names that need upgrading. Default is all")
    upgraded.add_argument("--legacy",       help="Upgrade applies to a legacy domain (v10 and before)")
    upgraded.add_argument("--debug",         help="Enable debugging.")
    upgraded.add_argument("--force",         help="Force operation.")
    upgraded.add_argument("--verbose",       help="Enable verbose output.")

    if os.environ.get('GENERATE_COMPLETION', ''):
        compgen.completion_from_parser(p, "ssm", ["ssm"], with_descriptions=True, with_functions=True)
        sys.exit(0)

    # Add -d with different help text to all subparsers
    # created  .add_argument("-d", type=pathlib.Path, help="The domain to create")
    # install  .add_argument("-d", type=pathlib.Path, help="The domain to install into")
    # uninstall.add_argument("-d", type=pathlib.Path, help="The domain to uninstall into")
    # publish  .add_argument("-d", type=pathlib.Path, help="The domain to publish into")
    # unpublish.add_argument("-d", type=pathlib.Path, help="The domain to unpublish into")
    # More to do




    return p.parse_args()

def main():
    args = get_args()

if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)

