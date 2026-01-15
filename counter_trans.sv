// counter transition class 

// ======================= ORIGINAL ==========================
/*
class count_trans;

    rand bit [3:0] din;
    rand bit up_down;
    rand bit load;
    bit [3:0] count;
    bit resetn;

    constraint data { din inside {[2:10]}; }
    constraint u_d  { up_down dist {1 := 5 , 0 := 5}; }
    constraint l_d  { load dist {1 := 4 , 0 := 6}; }

    function count_trans copy();
        copy = new();
        copy.din     = this.din;
        copy.up_down = this.up_down;
        copy.load    = this.load;
        copy.count   = this.count;
        copy.resetn  = this.resetn;
    endfunction

    function void display(string tag="");
        $display("----------------------------------------------------------");
        if(tag != "") $display("[%s] Transaction:", tag);
        $display("[DATA_IN] %0d | [UP_DOWN] %0d | [LOAD] %0d | [COUNT] %0d | [RESETN] %0d",
                 din, up_down, load, count, resetn);
        $display("----------------------------------------------------------");
    endfunction

endclass
*/

// =======================

class count_trans;

    rand bit [3:0] din;
    rand bit up_down;
    rand bit load;
    bit [3:0] count;
    bit resetn;

    constraint data { din inside {[2:10]}; }
    constraint u_d  { up_down dist {1 := 5 , 0 := 5}; }
    constraint l_d  { load dist {1 := 4 , 0 := 6}; }

    function void display(string tag="");
        $display("----------------------------------------------------------");
        if(tag != "") $display("[%s] Transaction:", tag);
        $display("[DATA_IN] %0d | [UP_DOWN] %0d | [LOAD] %0d | [COUNT] %0d | [RESETN] %0d",
                 din, up_down, load, count, resetn);
        $display("----------------------------------------------------------");
    endfunction

endclass