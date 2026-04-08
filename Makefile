# Makefile for net-utils lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

VERSION = 1.61
AUTHOR_VERSION = N/A
MAINTAINER = Steve Youngs <steve@youngs.au.com>
PACKAGE = net-utils
PKG_TYPE = single-file
REQUIRES = mail-lib gnus bbdb xemacs-base efs
CATEGORY = standard

DONTCOMPILE = _pkg.el auto-autoloads.el custom-load.el
ELCS = $(patsubst %.el,%.elc,$(filter-out $(DONTCOMPILE),$(wildcard *.el)))


include ../../XEmacs.rules
