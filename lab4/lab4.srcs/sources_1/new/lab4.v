module seg7LED(input[3:0]sw,output reg[6:0]seg);
    always@(*)begin
        case(sw)
            4'h0:seg=7'b1000000;
            4'h1:seg=7'b1111001;
            4'h2:seg=7'b0100100;
            4'h3:seg=7'b0110000;
            4'h4:seg=7'b0011001;
            4'h5:seg=7'b0010010;
            4'h6:seg=7'b0000010;
            4'h7:seg=7'b1111000;
            4'h8:seg=7'b0000000;
            4'h9:seg=7'b0010000;
            4'hA:seg=7'b0001000;
            4'hB:seg=7'b0000011;
            4'hC:seg=7'b1000110;
            4'hD:seg=7'b0100001;
            4'hE:seg=7'b0000110;
            4'hF:seg=7'b0001110;
            default:seg=7'b1111111;
        endcase
    end
endmodule

module seq_decector_board(input clk,input nreset,output[6:0]seg,output dp,output[3:0]an);
    wire[3:0]addr_counter;
    wire data_out;
    wire en_addr;
    wire count_en;
    wire[3:0]counter_value;
    reg once_more;
    reg cycle_done;  

    counter4bits addr_counter_inst(
        .clk(clk),
        .nreset(nreset),
        .en(en_addr),
        .counter(addr_counter)
    );
    
    rams_init_file sram_inst(
        .clk(clk),
        .we(1'b0),
        .addr(addr_counter),
        .din(1'b0),
        .dout(data_out)
    );
    

    always @(posedge clk or negedge nreset) begin
        if (!nreset) begin
            cycle_done <= 0;
            once_more <= 0;
        end else begin
            if (addr_counter == 15 && en_addr) begin
                cycle_done <= 1;
            end
            once_more <= (addr_counter == 15) && en_addr;
        end
    end
    

    assign en_addr = !cycle_done;
    

    wire en_fsm = en_addr || once_more;
    
    seq_detector_fsm fsm_inst(
        .clk(clk),
        .nreset(nreset),
        .data_in(data_out),
        .en_addr(en_fsm),
        .count_en(count_en)
    );
    
    counter4bits count_counter_inst(
        .clk(clk),
        .nreset(nreset),
        .en(count_en),
        .counter(counter_value)
    );
    
    seg7LED seg7_inst(.sw(counter_value),.seg(seg));
    
    assign an = 4'b1110;
    assign dp = 1'b1;
endmodule


module counter4bits(input clk,input nreset,input en,output reg[3:0]counter);
    always@(posedge clk or negedge nreset)begin
        if(!nreset)counter<=0;
        else if(en)counter<=counter+1;
    end
endmodule

module rams_init_file(input clk,input we,input[3:0]addr,input din,output reg dout);
    reg[15:0]mem=16'b1010100110101010;
    always@(posedge clk)begin
        if(we)mem[addr]<=din;
        dout<=mem[addr];
    end
endmodule

module seq_detector_fsm(input clk,input nreset,input data_in,input en_addr,output count_en);
    reg[2:0]state,next_state;
    parameter S0=0,S1=1,S2=2,S3=3,S4=4;

    always@(*)begin
        case(state)
            S0: next_state = data_in ? S0 : S1;
            S1: next_state = data_in ? S2 : S1;
            S2: next_state = data_in ? S0 : S3;
            S3: next_state = data_in ? S4 : S1;
            S4: next_state = data_in ? S0 : S3;
            default: next_state=S0;
        endcase
    end

    always@(posedge clk or negedge nreset)begin
        if(!nreset)state<=S0;
        else if(en_addr)state<=next_state;   
    end

    assign count_en=(next_state==S4);    
endmodule