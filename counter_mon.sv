// counter monitor class 

// ================= ORIGINAL ===================
/*
class count_mon;

    virtual count_if.DUT_MP dut_mp;
    count_trans mon_data;
    mailbox #(count_trans) mon2sb;

    function new(virtual count_if.DUT_MP dut_mp, mailbox #(count_trans) mon2sb);
        this.dut_mp = dut_mp;
        this.mon2sb = mon2sb;
    endfunction

    virtual task start();
        forever begin
            @(posedge dut_mp.dut_mp_cb);
            mon_data = new();
            mon_data.din     = dut_mp.dut_mp_cb.din;
            mon_data.load    = dut_mp.dut_mp_cb.load;
            mon_data.up_down = dut_mp.dut_mp_cb.up_down;
            mon_data.count   = dut_mp.dut_mp_cb.count;
            mon_data.resetn  = dut_mp.dut_mp_cb.resetn;

            $display("[MON] <<< Observed DUT Output: din=%0d, load=%0d, up_down=%0d, count=%0d",
                     mon_data.din, mon_data.load, mon_data.up_down, mon_data.count);

            mon2sb.put(mon_data);
        end
    endtask

endclass
*/

// ==============
class count_mon;

    virtual count_if.MON_MP mon_if;
    count_trans mon_data;
    count_trans data2rm;                    //D
    count_trans data2sb;                    //D
    mailbox #(count_trans) mon2sb;        
    mailbox #(count_trans) mon2rm;         //D

    function new(virtual count_if.MON_MP mon_if,
                 mailbox #(count_trans) mon2sb,
                 mailbox #(count_trans) mon2rm);
        this.mon_if = mon_if;
        this.mon2sb = mon2sb;
        this.mon2rm = mon2rm;           //D
        this.mon_data = new();          //D
    endfunction

    virtual task start();
    fork
        forever begin
            @(mon_if.mon_cb);
            begin
                mon_data.din     = mon_if.mon_cb.din;
                mon_data.load    = mon_if.mon_cb.load;
                mon_data.up_down = mon_if.mon_cb.up_down;
                mon_data.count   = mon_if.mon_cb.count;
                mon_data.resetn  = mon_if.mon_cb.resetn;             // is this correct
            end

            $display("[MON] <<< Observed DUT Output: din=%0d, load=%0d, up_down=%0d, count=%0d",
                     mon_data.din, mon_data.load, mon_data.up_down, mon_data.count);

            data2rm = new mon_data;
            data2sb = new mon_data;
            mon2rm.put(data2rm);
            mon2sb.put(data2sb);
        end
        join_none
    endtask

endclass