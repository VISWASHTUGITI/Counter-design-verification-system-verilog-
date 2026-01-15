// counter scorecard class

//====================== ORIGINAL ==============
/*
class count_sco;

    count_trans mon_data_sco;
    count_trans drv_data_sco;

    mailbox #(count_trans) mon2sb;
    mailbox #(count_trans) drv2sb;

    function new(mailbox #(count_trans) mon2sb, mailbox #(count_trans) drv2sb);
        this.mon2sb = mon2sb;
        this.drv2sb = drv2sb;
    endfunction

    task run();
        forever begin
            fork
                mon2sb.get(mon_data_sco);
                drv2sb.get(drv_data_sco);
            join
            compare(mon_data_sco, drv_data_sco);
        end
    endtask

    task compare(count_trans actual_data, count_trans expect_data);
        if (actual_data.count !== expect_data.count)
            $display("[SCO] ❌ MISMATCH! Actual count=%0d | Expected count=%0d",
                     actual_data.count, expect_data.count);
        else
            $display("[SCO] ✅ MATCH SUCCESS | Count=%0d", actual_data.count);
    endtask

endclass
*/

// ============================================
class count_sco;

    count_trans mon_data_sco;
    //count_trans drv_data_sco;
    count_trans rm_data_sco;

    mailbox #(count_trans) mon2sb;
    mailbox #(count_trans) rm2sb;
    // mailbox #(count_trans) drv2sb;

    function new(mailbox #(count_trans) mon2sb,
                 mailbox #(count_trans) rm2sb);
        this.mon2sb = mon2sb;
        //this.drv2sb = drv2sb;
        this.rm2sb = rm2sb;
    endfunction

    task run();
        forever begin
            fork
                mon2sb.get(mon_data_sco);
                //drv2sb.get(drv_data_sco);
                rm2sb.get(rm_data_sco);
            join
            compare(mon_data_sco, rm_data_sco);
        end
    endtask

    task compare(count_trans actual_data, count_trans expect_data);
        if (actual_data.count !== expect_data.count)
            $display("[SCO] MISMATCH! Actual count=%0d | Expected count=%0d",
                     actual_data.count, expect_data.count);
        else
            $display("[SCO] MATCH SUCCESS | Count=%0d", actual_data.count);
    endtask

endclass