interface basic_if;
    logic clk;
    logic rst_n;
    logic [7:0] data;
    logic valid;

    function automatic is_active();
        return valid && rst_n;
    endfunction

    task automatic reset();
        rst_n = 0;
        #10;
        rst_n = 1;
    endtask
endinterface