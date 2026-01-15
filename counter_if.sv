// interfacing of counter 

interface count_if (input bit clock , input bit resetn);
    
    logic [3:0] din;
    logic load;
    logic up_down;
    logic [3:0] count;

    // DRIVER clocking block
    clocking drv_cb @(posedge clock);       
        default input #1 output #1;
        output din, load, up_down;
    endclocking

    // DUT clocking block
    clocking mon_cb @(posedge clock);
        default input #1 output #1;
        input resetn, din, load, up_down, count;
    endclocking

    // Modports
    modport DRV_MP (clocking drv_cb);
    modport MON_MP (clocking mon_cb);

endinterface

// =================== ORIGINAL =======================
/*
interface count_if (input bit clock , input bit resetn);
    
    logic [3:0] din;
    logic load;
    logic up_down;
    logic [3:0] count;

    // DRIVER clocking block
    clocking drv_mp_cb @(posedge clock);
        default input #1 output #1;
        output din, load, up_down;
    endclocking

    // DUT clocking block
    clocking dut_mp_cb @(posedge clock);
        default input #1 output #1;
        input clock, resetn, din, load, up_down, count;
    endclocking

    // Modports
    modport DRV_MP (clocking drv_mp_cb);
    modport DUT_MP (clocking dut_mp_cb);

endinterface
*/