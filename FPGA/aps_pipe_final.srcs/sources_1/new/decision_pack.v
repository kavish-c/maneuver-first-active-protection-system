module decision_pack (
    input [2:0] threat_class,
    input maneuver,
    input deploy_softkill,
    input hardkill_cue,
    input [31:0] tti_word,
    output [31:0] decision_word
);
    assign decision_word = {24'b0, threat_class, maneuver, deploy_softkill, hardkill_cue};
    // tti_word sent as a separate transmitted word alongside this one
endmodule