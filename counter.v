// 4-Bit Synchronous Loadable Up-Down Counter 

module counter(
    input clock,
    input [3:0]din,
    input resetn,
    input load,
    input up_down,
    output reg [3:0] count
);

    always @(posedge clock) begin
        if(resetn) count <= 4'd2;
        else if(load)count <= din;
        else if(up_down ==  0)begin
            if(count >= 4'd10) count <= 4'd2;    
            else count <= count + 1'b1;
        end
        else begin
            if(count <= 4'd2) count <= 4'd10;
            else count <= count - 1'b1;
        end
    end
endmodule 


// ============================= ORIGINAL =========================
/*
module counter (
    input clock,
    input resetn,
    input [3:0] din,
    input load,
    input up_down,
    output reg [3:0] count
);

    always @(posedge clock) begin

        if (resetn) begin
            count <= 4'd0;
        end
        else if (load) begin
            count <= din;
        end
        else if (up_down == 0) begin
            if (count > 4'd12) begin
                count <= 4'd0;
            end
            else begin
                count <= count + 1'b1;
            end
        end
        else begin
            if ((count > 10) || (count < 2)) begin
                count <= 4'd10;
            end
            else begin
                count <= count - 1'b1;
            end
        end
    end

endmodule
*/