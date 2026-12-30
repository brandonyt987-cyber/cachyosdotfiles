-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------
require("modules.monitors")
---------------------
---- MY PROGRAMS ----
---------------------
require("modules.programs")
-------------------
---- AUTOSTART ----
-------------------
require("modules.autostart")
-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
require("modules.env")
-----------------------
----- PERMISSIONS -----
-----------------------

-----------------------
---- LOOK AND FEEL ----
-----------------------

require("modules.colors")
require("modules.decoration")
require("modules.animations")

----------------
----  MISC  ----
----------------

require("modules.misc")

----------------
---- LAYERS ----
----------------

require("modules.layout")

---------------
---- INPUT ----
---------------

require("modules.input")

---------------------
---- KEYBINDINGS ----
---------------------

require("modules.binds")

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/
require("modules.windowrules")
