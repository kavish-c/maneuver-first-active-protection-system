function export_coe(data, filename, frac_bits, word_bits)
    % data      = your float vector (e.g., range_all, v_all)
    % filename  = output file, e.g. 'rpg7_range.coe'
    % frac_bits = fractional bits (e.g., 16 for Q16.16)
    % word_bits = total word width (e.g., 32)

    scale = 2^frac_bits;
    fixed_vals = round(data .* scale);

    % clamp to representable range for signed word_bits
    max_val = 2^(word_bits-1) - 1;
    min_val = -2^(word_bits-1);
    fixed_vals = max(min(fixed_vals, max_val), min_val);

    % convert to unsigned 2's complement representation for hex output
    fixed_vals(fixed_vals < 0) = fixed_vals(fixed_vals < 0) + 2^word_bits;

    fid = fopen(filename, 'w');
    fprintf(fid, 'memory_initialization_radix=16;\n');
    fprintf(fid, 'memory_initialization_vector=\n');

    hex_digits = word_bits/4;   % e.g., 32 bits = 8 hex digits
    for i = 1:length(fixed_vals)
        if i < length(fixed_vals)
            fprintf(fid, '%0*X,\n', hex_digits, fixed_vals(i));
        else
            fprintf(fid, '%0*X;\n', hex_digits, fixed_vals(i));  % last line ends with ;
        end
    end
    fclose(fid);
    fprintf('Wrote %d samples to %s\n', length(fixed_vals), filename);
end