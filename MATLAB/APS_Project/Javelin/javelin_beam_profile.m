function y_beam = javelin_beam_profile(x, apex_height, apex_fraction, engagement_range, target_drop)
    apex_x = apex_fraction * engagement_range;
    if x <= apex_x
        y_beam = (apex_height/apex_x) * x;   % climb phase
    else
        y_beam = apex_height + (target_drop - apex_height) * (x - apex_x)/(engagement_range - apex_x);  % dive phase
    end
end