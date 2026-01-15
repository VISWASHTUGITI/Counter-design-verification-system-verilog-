// generator class code 

// ================= ORIGINAL =========================
/*
class count_gen;

    count_trans gen_count;
    count_trans copy_gen;
    mailbox #(count_trans) gen2drv;

    function new(mailbox #(count_trans) gen2drv);
        this.gen2drv = gen2drv;
    endfunction

    virtual task start();
        fork
            repeat(10) begin
                gen_count = new();
                assert(gen_count.randomize()) else $display("[GEN] Randomization failed");

                $display("\n[GEN] ---------------- New Transaction ----------------");
                gen_count.display("GEN");

                copy_gen = gen_count.copy();
                gen2drv.put(copy_gen);
              #10 ;
            end
        join_none
      
    endtask

endclass
*/

//=============== 
class count_gen;

    count_trans gen_count;
    count_trans copy_gen;
    mailbox #(count_trans) gen2drv;

    function new(mailbox #(count_trans) gen2drv);
        this.gen2drv = gen2drv;
    endfunction

    virtual task start();
        fork
            repeat(10) begin
                gen_count = new();
                assert(gen_count.randomize()) else $display("[GEN] Randomization failed");

                $display("\n[GEN] ---------------- New Transaction ----------------");
                gen_count.display("GEN");

                copy_gen = new gen_count;
                gen2drv.put(copy_gen);
            end
        join_none
      
    endtask

endclass