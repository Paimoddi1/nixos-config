{ pkgs, inputs, ... }:

{
  imports = [
    inputs.mangowm.hmModules.mango
  ];

  wayland.windowManager.mango = {
    enable = true;

    autostart_sh = "
      autostart &
      ";

    #BINDS
    settings = {
      bind = [
        #apertura app
        "SUPER,t,spawn,kitty"
        "SUPER,space,spawn, rofi -show drun"
        "SUPER,z,spawn,zen"
        "SUPER,e,spawn,kitty | superfile"
        #selezione tags
        "SUPER,1,comboview,1"
        "SUPER,2,comboview,2"
        "SUPER,3,comboview,3"
        "SUPER,4,comboview,4"
        "SUPER,5,comboview,5"
        "SUPER,6,comboview,6"
        "SUPER,7,comboview,7"
        "SUPER,8,comboview,8"
        "SUPER,9,comboview,9"
        #parametri master
        #"SUPER,i,incnmaster,+1"
        #"SUPER,incnmaster,-1"
        #toggle
        "SUPER,f,togglefullscreen,"
        "SUPER,v,togglefloating,"
        "SUPER,0,toggleoverview"
        #binds di servizio
        "SUPER,q,killclient"
        "SUPER+SHIFT,r,reload_config"
        "SUPER,m,quit"
        #
        #selezioen layout
        "SUPER+SHIFT,t,setlayout,tile"
        "SUPER+SHIFT,v,setlayout,vertical_grid"
        "SUPER+SHIFT,c,setlayout,spiral"
        "SUPER+SHIFT,x,setlayout,scroller"
        "SUPER+SHIFT,d,setlayout,dwindle"
        "SUPER+SHIFT,n,switch_layout"
        "SUPER+SHIFT,a,togglegaps"
        #
        #movimento in floating (SUPER v)
        "CTRL+SHIFT,k,smartmovewin,up"
        "CTRL+SHIFT,j,smartmovewin,down"
        "CTRL+SHIFT,h,smartmovewin,left"
        "CTRL+SHIFT,l,smartmovewin,right"
        #
        #cambio focus
        "SUPER,j,focusstack,next"
        "SUPER,k,focusstack,prev"
        "SUPER,h,focusdir,left"
        "SUPER,l,focusdir,right"
        #
        #cambio finestra
        "SUPER+SHIFT,k,exchange_client,up"
        "SUPER+SHIFT,j,exchange_client,down"
        "SUPER+SHIFT,h,exchange_client,left"
        "SUPER+SHIFT,l,exchange_client,right"
        #luminosità
        "NONE,XF86MonBrightnessUp,spawn,brightnessctl s +2%"
        "SHIFT,XF86MonBrightnessUp,spawn,brightnessctl s 100%"
        "NONE,XF86MonBrightnessDown,spawn,brightnessctl s 2%-"
        "SHIFT,XF86MonBrightnessDown,spawn,brightnessctl s 1%"
        #audio
        "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume @DEFAULT_SINK@ 5%+"
        "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_SINK@ 5%-"
        "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_SINK@ toggle"
        "SHIFT,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_SOURCE@ toggle"
      ];
      mousebind = [
        "SUPER,btn_left,moveresize,curmove"
        "SUPER,btn_right,moveresize,curresize"
      ];
      disable_trackpad = true;
      #LOOK N FEEL
      #blur
      blur = 1;
      blur_layer = 1;
      blur_optimized = 1;
      blur_params_num_passes = 2;
      blur_params_radius = 3;
      blur_params_noise = 0.02;
      blur_params_brightness = 0.9;
      blur_params_contrast = 0.9;
      blur_params_saturation = 1.2;
      #shadows
      shadows = 1;
      layer_shadows = 1;
      shadow_only_floating = 1;
      shadows_size = 12;
      shadows_blur = 15;
      shadows_position_x = 0;
      shadows_position_y = 0;
      shadows_color = "#FFFFFF";
      #animationss
      animations = 1;
      layer_animations = 1;
      animation_type_open = "zoom";
      animation_type_close = "slide";
      layer_animation_type_open = "slide";
      layer_animation_type_close = "slide";
      animation_fade_in = 1;
      animation_fade_out = 1;
      tag_animation_direction = 1;
      zoom_initial_ratio = 0.3;
      zoom_end_ratio = 0.7;
      fade_in_begin_opacity = 0.6;
      fade_out_begin_opacity = 0.8;
      animation_duration_move = 500;
      animation_duration_open = 400;
      animation_duration_tag = 350;
      animation_duration_close = 800;
      animation_curve_open = "0.46,1.0,0.29,1.1";
      animation_curve_move = "0.46,1.0,0.29,1";
      animation_curve_tag = "0.46,1.0,0.29,1";
      animation_curve_close = "0.08,0.92,0,1";
      #altro
      gap_inner_horizontal = 5;
      gap_inner_vertical = 5;
      gap_outer_horizontal = 5;
      gap_outer_vertical = 5;
      border_px = 4;
      no_border_when_single = 0;
      focus_color = "0xee9b00ff";
      #MONITOR E LAYOUT
      #monitor
      monitor_rule = [
        "name:eDP-1,height:1080,width:1920,refresh:60,x:1920,y:0"
        "name:HDMI-A-2,height:1080,width:1920,refresh:60,x:0,y:0"
      ];
      #impostazioni master layout
      new_is_master = 0;
      #tagrules
      #   tagrule = [
      #    "id:5,layout_name:tile"
      #    "id:6,layout_name:tile"
      #    "id:7,layout_name:tile"
      #    "id:1,layout_name:tile"
      #    "id:2,layout_name:tile"
      #    "id:3,layout_name:tile"
      #    "id:4,layout_name:tile"
      #    "id:8,layout_name:tile"
      #    "id:9,layout_name:tile"
      #
      #  ];

    };

  };
  xdg.configFile."mango/config".text = ''
    exec = /run/current-system/sw/bin/autostart
  '';
}
