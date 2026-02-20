package require httpios 1.0

# initialize the parameters that configured from IOS CLI
proc init_configs { }  {
    global path one two three four five six seven eight nine

    set path [infotag get cfg_avpair audio-file]
    set names {"one" "two" "three" "four" "five" "six" "seven" "eight" "nine"}
    foreach name $names {
        if {[infotag get cfg_avpair_exists url-$name]} {
            set $name [infotag get cfg_avpair url-$name]
        } else {
            set $name ""
        }
    }
}
 
#procedure to play audio file
proc act_Media { } {
    global playbackFile

    leg proceeding leg_incoming
    leg connect leg_incoming
    media play leg_incoming $playbackFile
}

proc play_audio { } {
    global path
    media play leg_incoming ${path}
}

proc collect_digits { } {
    set params(interruptPrompt) true
    set params(initialDigitTimeout) 10
    set params(interDigitTimeout) 10
    set params(maxDigits) 1
    set params(terminationKey) "#"
    leg collectdigits leg_incoming params
}

# disconnect the call
proc act_Cleanup { } {
    call close
}

proc sel_url { } {
    fsm setstate SELURL
    collect_digits
    play_audio 
}

# Callback to handle the HTTP response
proc http_callback {token} {
    if {[::httpios::status $token] == "ok"} {
        #do nothing
    } else {
        #also do nothing
    }
    ::httpios::cleanup $token
    sel_url
}
 
proc parse_url { } {
    global one two three four five six seven eight nine
    fsm setstate PARSEURL
    set url ""
    set digits [infotag get evt_dcdigits]
    switch -exact $digits {
        1 {set url $one}
        2 {set url $two}
        3 {set url $three}
        4 {set url $four}
        5 {set url $five}
        6 {set url $six}
        7 {set url $seven}
        8 {set url $eight}
        9 {set url $nine}
    }
    if {$url == ""} {
        sel_url
    } else {
        ::httpios::geturl $url -command http_callback -timeout 5000
    }
}

proc init_call { } {
    leg proceeding leg_incoming
    leg connect leg_incoming
    sel_url
}

init_configs
set fsm(any_state,ev_disconnected) "act_Cleanup same_state"
set fsm(CALL_INIT,ev_handoff) "init_call SELURL"
set fsm(CALL_INIT,ev_setup_indication) "init_call SELURL"

set fsm(SELURL,ev_collectdigits_done) "parse_url PARSEURL"


set fsm(PLAYBACK,ev_media_done) "act_Cleanup same_state"

fsm define fsm CALL_INIT
