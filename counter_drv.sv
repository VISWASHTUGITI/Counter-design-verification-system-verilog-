// counter driver class 

//======================= ORIGINAL ================
/*
class count_drv;

    virtual count_if.DRV_MP drv_mp;
    count_trans drv_count;
    count_trans drv_rm;

    mailbox #(count_trans) gen2drv;
    mailbox #(count_trans) drv2rm;

    function new(virtual count_if.DRV_MP drv_mp,
                 mailbox #(count_trans) gen2drv,
                 mailbox #(count_trans) drv2rm);
        this.gen2drv = gen2drv;
        this.drv2rm  = drv2rm;
        this.drv_mp  = drv_mp;
    endfunction

    virtual task start();
        fork
            forever begin
                gen2drv.get(drv_count);
                $display("\n[DRV] >>> Received transaction from Generator");
                drv_count.display("DRV");

                @(posedge drv_mp.drv_mp_cb);
                drv_mp.drv_mp_cb.din   <= drv_count.din;
                drv_mp.drv_mp_cb.load  <= drv_count.load;

                @(posedge drv_mp.drv_mp_cb);
                drv_mp.drv_mp_cb.up_down <= drv_count.up_down;

                $display("[DRV] >>> Driven to DUT: din=%0d, load=%0d, up_down=%0d",
                         drv_count.din, drv_count.load, drv_count.up_down);

                repeat(5) @(posedge drv_mp.drv_mp_cb);
                drv_rm = drv_count.copy();
                drv2rm.put(drv_rm);
            end
        join_none
    endtask

endclass
*/

//================= 
class count_drv;

    virtual count_if.DRV_MP drv_if;
    count_trans drv_count;

    mailbox #(count_trans) gen2drv;

    function new(virtual count_if.DRV_MP drv_if,
                 mailbox #(count_trans) gen2drv);
        this.gen2drv = gen2drv;
        this.drv_if  = drv_if;
    endfunction

    virtual task start();
        fork
            forever begin
                gen2drv.get(drv_count);
                // $display("\n[DRV] >>> Received transaction from Generator");
                // drv_count.display("DRV");

                @(drv_if.drv_cb);
                drv_if.drv_cb.din   <= drv_count.din;
                drv_if.drv_cb.load  <= drv_count.load;
                // drv_if.drv_cb.resetn <= drv_count.resetn;
                drv_if.drv_cb.up_down <= drv_count.up_down;           // why do not transfered the up_down here

                $display("[DRV] >>> Driven to DUT: din=%0d, load=%0d, up_down=%0d",drv_count.din, drv_count.load, drv_count.up_down);

            end
        join_none
    endtask

endclass
