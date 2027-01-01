{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    extraPackages = [
      pkgs.gpu-screen-recorder
      pkgs.slurp
    ];

    settings = {
      plugins = {
        enabled = [ "noctalia/screen_recorder" ];
        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins}";
            enabled = true;
          }
        ];
      };
      plugin_settings."noctalia/screen_recorder".hide_inactive = true;

      audio.enable_volume_sounds = false;
      backdrop = {
        enabled = true;
        tint_intensity = 0.9;
      };
      bar = {
        order = [ "Main" ];
        Main = {
          capsule = true;
          center = [ "workspaces" ];
          end = [
            "tray"
            "notifications"
            "volume"
            "bluetooth"
            "network"
            "battery"
            "control-center"
          ];
          margin_edge = 0;
          margin_ends = 0;
          radius = 0;
          scale = 0.9;
          show_on_workspace_switch = false;
          start = [
            "privacy"
            "clock"
            "media"
          ];
        };
      };

      battery.warning_threshold = 20;

      control_center = {
        sidebar = "none";
        sidebar_section = "none";
        calendar.show_events_card = false;
      };

      idle = {
        behavior_order = [
          "Reduce Brightness"
          "lock"
          "screen-off"
          "lock-and-suspend"
        ];
        pre_action_fade_seconds = 0;
        behavior = {
          "Reduce Brightness" = {
            action = "command";
            command = "brightnessctl -s set 20%";
            enabled = true;
            resume_command = "brightnessctl -r";
            timeout = 300.0;
          };
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = false;
            timeout = 900.0;
          };
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 900.0;
          };
        };
      };
      lockscreen = {
        fingerprint = false;
        tint_intensity = 0.5;
        grace_period_seconds = 2;
        transition = [ "melt" ];
        transition_duration = 400;
      };
      lockscreen_widgets = {
        enabled = true;
        schema_version = 2;
        widget_order = [
          "lockscreen-login-box@winit"
          "lockscreen-login-box@WAYLAND-1"
          "lockscreen-login-box@eDP-1"
          "lockscreen-widget-0000000000000001"
          "lockscreen-widget-0000000000000003"
        ];
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        widget = {
          "lockscreen-login-box@WAYLAND-1" = {
            box_height = 196.0;
            box_width = 720.0;
            cx = 320.0;
            cy = 241.0;
            output = "WAYLAND-1";
            placement_height = 0.0;
            placement_width = 0.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_password_reveal = false;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          };
          "lockscreen-login-box@eDP-1" = {
            box_height = 128.0;
            box_width = 720.0;
            cx = 800.0;
            cy = 628.0;
            output = "eDP-1";
            placement_height = 1000.0;
            placement_width = 1600.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "on_primary";
              background_opacity = 0.0;
              background_radius = 31.0;
              center_password_text = true;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = false;
              show_login_button = false;
              show_media = false;
              show_password_reveal = false;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = false;
            };
          };
          "lockscreen-login-box@winit" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 772.0;
            cy = 1647.0;
            output = "winit";
            placement_height = 0.0;
            placement_width = 0.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          };
          lockscreen-widget-0000000000000001 = {
            box_height = 256.0;
            box_width = 624.0;
            cx = 800.0;
            cy = 276.0;
            output = "eDP-1";
            placement_height = 1000.0;
            placement_width = 1600.0;
            rotation = 0.0;
            type = "clock";
            settings = {
              background = false;
              center_text = true;
              clock_style = "digital";
              color = "primary";
              shadow = true;
            };
          };
          lockscreen-widget-0000000000000003 = {
            box_height = 112.0;
            box_width = 448.0;
            cx = 256.0;
            cy = 916.0;
            output = "eDP-1";
            placement_height = 1000.0;
            placement_width = 1600.0;
            rotation = 0.0;
            type = "audio_visualizer";
            settings = {
              background = false;
              background_color = "surface";
              bands = 24;
              centered = false;
              color_1 = "primary";
              color_2 = "on_primary";
              mirrored = false;
              show_when_idle = false;
            };
          };
        };
      };
      notification.history_retention_hours = 2;
      osd = {
        offset_y = 20;
        position = "bottom_center";
      };

      shell = {
        app_icon_color = "primary";
        polkit_agent = true;
        settings_show_advanced = true;

        greeter_sync.auto_sync = true;

        launcher = {
          categories = false;
          layout = "simple";
        };

        panel = {
          open_near_click_control_center = true;
          session_placement = "floating";
          session_position = "center";
        };

        screenshot = {
          confirm_region = true;
          directory = "~/Pictures/Screenshots";
          remember_last_region = true;
          save_to_file = false;
        };

        shadow.direction = "center";
      };

      system.monitor.enabled = false;
      theme = {
        builtin = "Noctalia";
        community_palette = "Oxocarbon";
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-rainbow";
        templates = {
          builtin_ids = [
            "cava"
            "foot"
            "gtk3"
            "gtk4"
            "ghostty"
            "hyprland"
            "kcolorscheme"
            "niri"
            "qt"
            "umbriel"
          ];
          community_ids = [
            "pywalfox"
            "prismlauncher"
            "zed"
          ];
        };
      };
      wallpaper = {
        directory = "/home/vikas/Pictures/Wallpapers";
        transition = [
          "honeycomb"
          "stripes"
          "wipe"
        ];
        default.path = "/home/vikas/Pictures/Wallpapers/wallhaven-lyz3d2.png";
      };
      weather.enabled = false;
      widget = {
        battery.show_label = false;
        clock.format = "{:%-I:%M %p %a, %b %d}";
        control-center.glyph = "snowflake";

        media = {
          hide_when_no_media = true;
          title_scroll = "on_hover";
          actions.right = "none";
        };

        network.show_label = false;
        notifications.hide_when_no_unread = true;

        privacy = {
          active_color = "error";
          hide_inactive = true;
          scale = 1.1;
        };

        tray.drawer = true;
        volume.show_label = false;
        workspaces.show_labels = false;
      };
    };
  };
}
