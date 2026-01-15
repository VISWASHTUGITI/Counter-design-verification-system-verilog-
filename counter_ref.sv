// counter reference model 

// ============== ORIGINAL =============
/*
class count_ref;

    mailbox #(count_trans) drv2rm;
    mailbox #(count_trans) rm2sb;

    count_trans exp_trans;
    count_trans pass;
    int exp_count;

    function new(mailbox #(count_trans) drv2rm, mailbox #(count_trans) rm2sb);
        this.drv2rm = drv2rm;
        this.rm2sb  = rm2sb;
        exp_count   = 0;
    endfunction

    task run();
        fork
            forever begin
                drv2rm.get(exp_trans);
                pass = new();

                if (!exp_trans.resetn)
                    exp_count = 0;
                else if (exp_trans.load)
                    exp_count = exp_trans.din;
                else if (exp_trans.up_down)
                    exp_count = exp_count + 1'b1;
                else
                    exp_count = exp_count - 1'b1;

                pass.din     = exp_trans.din;
                pass.load    = exp_trans.load;
                pass.up_down = exp_trans.up_down;
                pass.count   = exp_count;
                pass.resetn  = exp_trans.resetn;

                rm2sb.put(pass);
            end
        join_none
    endtask

endclass
*/

// ==========
class count_ref;

    // mailbox #(count_trans) drv2rm;
    mailbox #(count_trans) mon2rm;
    mailbox #(count_trans) rm2sb;

    //count_trans exp_trans;
    count_trans pass;
    // int exp_count;

    count_trans mon_data;

    logic [3:0] rf_data;

    function new(mailbox #(count_trans) mon2rm,
                 mailbox #(count_trans) rm2sb);
        //this.drv2rm = drv2rm;
        this.mon2rm = mon2rm;
        this.rm2sb  = rm2sb;
        pass = new();
    endfunction

    virtual task run();                 // virtual keyword
        fork
            forever begin
                mon2rm.get(mon_data);
                pass = new();

                if (mon_data.resetn)
                    rf_data = 4'd2;
                else if (mon_data.load)
                    rf_data = mon_data.din;
                else if (mon_data.up_down == 0)begin
                    if(rf_data>=10) rf_data = 4'd2;
                    else rf_data = rf_data + 1'b1;
                end
                else begin
                    if(rf_data<=2) rf_data = 4'd10;
                    else rf_data = rf_data - 1'b1;
                end

                pass.din     = mon_data.din;
                pass.load    = mon_data.load;
                pass.up_down = mon_data.up_down;
                pass.count   = rf_data; /////////// 
                pass.resetn  = mon_data.resetn;

                rm2sb.put(pass);
            end
        join_none
    endtask

endclass

