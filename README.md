# 《数字逻辑》实验手册

## 实验一 3-8译码器（20分）

**实验目的**：熟悉vivado的行为级模拟

**实验内容**
1. 按照《实验指导》完成2-4译码器的代码编写和行为模拟
2. 模拟上述过程，完成3-8译码器的代码编写和行为模拟

### 1. 【3-8译码器的verilog程序】（5分）

请使用always语句写出3-8译码器模块的verilog程序，其中模块名，输入和输出变量的名称已经固定。

```verilog
module decoder3to8(
    input [2:0] din,
    output reg [7:0] dout
    );
    
    always @(*)
    begin
        case(din)
            3'b000: dout = 8'b00000001;  
            3'b001: dout = 8'b00000010;  
            3'b010: dout = 8'b00000100;  
            3'b011: dout = 8'b00001000;  
            3'b100: dout = 8'b00010000; 
            3'b101: dout = 8'b00100000;  
            3'b110: dout = 8'b01000000;  
            3'b111: dout = 8'b10000000; 
        endcase
    end
endmodule
```

### 2.【测试程序】（5分）

请设计一个测试程序，要求每10ns，3-8译码器的输入Din都发生改变，且改变8次，恰好覆盖Din的所有可能取值范围。

```verilog
module tb_decoder3to8();
    reg [2:0] din;
    wire [7:0] dout;
    
    decoder3to8 decoder3to8_dut (
        .din(din),
        .dout(dout)
    );
    
    initial begin
        din = 3'b000;
        #10
        din = 3'b001;
        #10
        din = 3'b010;
        #10
        din = 3'b011;
        #10
        din = 3'b100;
        #10
        din = 3'b101;
        #10
        din = 3'b110;
        #10
        din = 3'b111;
        #10
        $finish;
    end
endmodule
```

### 3.【行为模拟】（10分）

使用上述3-8译码器的测试程序，使用vivado软件模拟3-8译码器的执行过程。请给出模拟结果截图。

## 实验二 模3电路（20分）

**实验目的**：熟悉verilog中的模块组合使用方法。使用模拟验证设计的正确性。

**实验内容**：设计一个输入为A（16位），输出为d（2位）的组合逻辑电路，使得d≡A mod 3。

### 1.【4位输入，2位输出的模3电路】（5分）

请给出上述电路的真值表

| a3 | a2 | a1 | a0 | dout |
|----|----|----|----|------|
| 0  | 0  | 0  | 0  | 0    |
| 0  | 0  | 0  | 1  | 1    |
| 0  | 0  | 1  | 0  | 2    |
| 0  | 0  | 1  | 1  | 0    |
| 0  | 1  | 0  | 0  | 1    |
| 0  | 1  | 0  | 1  | 2    |
| 0  | 1  | 1  | 0  | 0    |
| 0  | 1  | 1  | 1  | 1    |
| 1  | 0  | 0  | 0  | 2    |
| 1  | 0  | 0  | 1  | 0    |
| 1  | 0  | 1  | 0  | 1    |
| 1  | 0  | 1  | 1  | 2    |
| 1  | 1  | 0  | 0  | 0    |
| 1  | 1  | 0  | 1  | 1    |
| 1  | 1  | 1  | 0  | 2    |
| 1  | 1  | 1  | 1  | 0    |

请根据上述真值表，使用always语句实现verilog程序

```verilog
module mod3for4bits(
    input [3:0] din,      
    output reg [1:0] dout 
);
always @(*) 
begin
    case(din)
        4'd0:  dout = 2'b00;   
        4'd1:  dout = 2'b01;  
        4'd2:  dout = 2'b10;  
        4'd3:  dout = 2'b00;  
        4'd4:  dout = 2'b01;  
        4'd5:  dout = 2'b10;  
        4'd6:  dout = 2'b00;  
        4'd7:  dout = 2'b01;  
        4'd8:  dout = 2'b10;  
        4'd9:  dout = 2'b00;  
        4'd10: dout = 2'b01;  
        4'd11: dout = 2'b10;  
        4'd12: dout = 2'b00;  
        4'd13: dout = 2'b01;  
        4'd14: dout = 2'b10;  
        4'd15: dout = 2'b00;  
    endcase
end
endmodule
```

### 2.【16位输入模3电路】（10分）

根据下述公式，将第一节所述的模3电路组合，形成16位输入的模3电路
a=a15_12×163+a11_8×162+a7_4×161+a3_0×164 其中ai_j均为4位二进制数
≡(a15_12)+(a11_8)+(a7__4)+(a3_0) mod 3
≡t15_12+t11_8+t7_4+t3_0 mod 3  其中ti_j均为2位二进制数
≡(t15_12×4+t11_8)+(t7_4×4+t3_0) mod 3  
≡t15_8+t7_0 mod 3
≡t15_8×4+t7_0 mod 3
≡t15_0 mod 3

```verilog
module mod3for16bits(
    input [15:0] a,
    output [1:0] dout
    );
    wire[1:0] t15_12,t11_8,t7_4,t3_0;
    mod3for4bits mod3for4bits_0(
        .din(a[3:0]),
        .dout(t3_0)
    );
    mod3for4bits mod3for4bits_1(
        .din(a[7:4]),
        .dout(t7_4)
    );
    mod3for4bits mod3for4bits_2(
        .din(a[11:8]),
        .dout(t11_8)
    );
    mod3for4bits mod3for4bits_3(
        .din(a[15:12]),
        .dout(t15_12)
    );
    wire[1:0] t15_8,t7_0;
    mod3for4bits mod3for4bits_4(
        .din({t15_12,t11_8}),
        .dout(t15_8)
    );
    mod3for4bits mod3for4bits_5(
        .din({t7_4,t3_0}),
        .dout(t7_0)
    );
    wire[1:0] t15_0;
    mod3for4bits mod3for4bits_6(
        .din({t15_8,t7_0}),
        .dout(dout)
    );
endmodule
```

### 3. 【测试案例】（5分）

设计测试程序，16位的输入分别为0，1，2，3，1000，1001，1002，验证程序的正确性。请给出测试程序

```verilog
module tb_mod3for16bits();
    reg[15:0] din;
    wire[1:0] dout;
    mod3for16bits mod3for16bits_dut(
        .a(din),
        .dout(dout)
    );
    initial begin
        din=16'd0;
        #10
        din = 16'd1;
        #10
        din = 16'd2;
        #10
        din = 16'd3;
        #10
        din = 16'd1000;
        #10
        din = 16'd1001;
        #10
        din = 16'd1002;
        #10
        $finish;
    end
endmodule
```

请给出模拟器的波形图。

## 实验三 7段数码管（25分）

**实验目的**：
1. 熟悉vivado开发环境，了解FPGA开发流程
2. 熟悉BASYS3 开发板I/O功能

**实验内容**：
示例代码的输入为SW3,…,SW0，输出为第0号7段数码管。SW3,…,SW0表示一个4位二进制数，在第0号7段数码管上显示出该数的内容（仅仅包含0~9）。
请补充代码增强以下功能：
1. 能显示0~F。
2. 输入为SW15,…,SW0，看作4个4位二进制数。分别在4个7段数码管上显示这4个4位二进制数。

### 1. 【7段数码管的改进】（5分）

在原有程序的基础上，使得7段数码管能够显示0,…,9,A,b,C,d,E,F等16进制数。请给出修改后的7段数码管显示模块，其中模块名和输入/输出已经确定。

```verilog
module seg7LED(
    input [3:0] sw,
    output reg [6:0] seg
);
always @(*) begin
    case(sw)       // 段码顺序：g f e d c b a
        4'h0: seg = 7'b1000000; //0
        4'h1: seg = 7'b1111001; //1
        4'h2: seg = 7'b0100100; //2
        4'h3: seg = 7'b0110000; //3
        4'h4: seg = 7'b0011001; //4
        4'h5: seg = 7'b0010010; //5
        4'h6: seg = 7'b0000010; //6
        4'h7: seg = 7'b1111000; //7
        4'h8: seg = 7'b0000000; //8
        4'h9: seg = 7'b0010000; //9
        4'hA: seg = 7'b0001000; //A
        4'hB: seg = 7'b0000011; //b
        4'hC: seg = 7'b1000110; //C
        4'hD: seg = 7'b0100001; //d
        4'hE: seg = 7'b0000110; //E
        4'hF: seg = 7'b0001110; //F
        default: seg = 7'b1111111;
    endcase
end
endmodule
```

### 2. 【AN信号的处理】（10分）

在电路板上，四个7段数码管需要使用不同的AN信号控制，时序要求如上图所示。请描述你是如何产生这四个AN信号，并给出相关代码片段。

为了解决一一对应的问题，我利用了case结构，这样不同的时间片就会与不同的位数对应起来。

```verilog
module lab3(
    input clk,
    input [15:0] sw,
    output [6:0] seg,
    output dp,
    output reg [3:0] an
);

// 时钟分频，生成扫描频率
reg [16:0] counter;
always @(posedge clk) begin
    counter <= counter + 1;
end

// 2位扫描计数器，控制数码管切换
reg [1:0] scan;
always @(posedge counter[16]) begin
    scan <= scan + 1;
end

reg [3:0] selected_data; // 根据当前扫描到的数码管（scan）选择对应的4位数据
always @(*) begin
    case(scan)	//保持scan和输入的十六bit数的数位一一对应和同步
        2'b00: selected_data = sw[15:12];  
        2'b01: selected_data = sw[11:8];
        2'b10: selected_data = sw[7:4];
        2'b11: selected_data = sw[3:0];    
    endcase
end

// 生成an序号
always @(*) begin
    case(scan)	//保持an和scan的一一对应和同步，an就能连接到正确的数码管上
        2'b00: an = 4'b0111;  //激活最左数码管
        2'b01: an = 4'b1011;
        2'b10: an = 4'b1101;
        2'b11: an = 4'b1110;  // 激活最右数码管
    endcase
end

// 实例化7段译码模块
seg7LED u_seg7 (
    .sw(selected_data),
    .seg(seg)
);

assign dp = 1'b1;
endmodule
```

### 3. 【在电路板上实现】（10分）

设置16个开关内容为1011_1111_0101_1110，给出7段数码管的实况照片。

## 实验四 序列检测器（35分）

请完成一个序列检测器，检测16*1bit存储器中二进制数据流中"0101"出现的次数，并在7段数码管上显示。存储器中的内容由外部文件预先设置。

### 1. 【总体结构设计】（5分）

请给出电路的总体结构设计图，并加以说明。

counter4bits作为地址生成器，通过时钟驱动逐步输出0-15的地址信号；rams_init_file模块根据地址信号读取预存的16位序列数据；seq_detector_fsm模块通过五状态机（S0-S4）逐比特检测"0101"模式，检测成功时通过count_en信号触发counter4bits计数器累加。最终计数值通过seg7LED模块转换为七段数码管信号，所有模块通过nreset同步初始化，en_addr控制地址递增节奏，实现上电自动运行。

根据实验后面的要求，由于lab4只需要在最低的7段数码管上显示，所以直接an[3:0]=1110指定最低位数码管显示，就可以形成从数据读取→模式检测→结果输出的完整数据链路。上面是完整的设计图（schematic）。

在课堂上，老师指导我们增加一个start和一个finish状态来阻止一个周期后时序机不断循环。但是我使用了另外一个方法，通过在顶层模块中加入了一个变量cycle_down和一个与原本的地址计数并联的one_more电线解决了问题。我将顶层模块的代码放在了文档最后面的附录之中。

### 2. 【带初始化的SRAM】（5分）

请设计一个深度为16，数据宽度为1位的SRAM，用于存储待检测的序列。该SRAM的接口如下所示，存储器内容由rams_init_file.data文件给出，具体内容为：0101010110010101
请参考UG901:Vivado Design Suite User Guide中"Specifying RAM Initial Contents in an External Data File"章节。

```verilog
module rams_init_file(
    input clk,
    input we,
    input [3:0] addr,
    input din,
    output reg dout
);
    reg  ram [0:15]; 

    initial begin
        $readmemb("rams_init_file.data", ram);
    end

    always @(posedge clk) begin
        if(we) ram[addr] <= din;
        dout <= ram[addr];
    end
endmodule
```

### 3. 【4位计数器】（5分）

请设计一个4位计数器：复位后为0；当使能信号en等于1时，每个周期计数器值加1。输出为计数器的值。

```verilog
module counter4bits(
    input clk,
    input nreset,
    input en,
    output reg [3:0] counter
);
    always @(posedge clk or negedge nreset) begin
        if(!nreset) counter <= 0;
        else if(en) counter <= counter + 1;
    end
endmodule
```

### 4.【状态机设计】（10分）

该状态机需要具备两个功能：1）能检测序列；2）当存储器中16位数全部读出后，进入结束状态。请给出状态机的状态转移图。

我使用的是moore型状态机设计

下面是代码实现:

```verilog
module seq_detector_fsm(
input clk,
input nreset,
input data_in,
input en_addr,
output count_en
);

reg[2:0]state,next_state;
parameter S0=3'b000;
parameter S1=3'b001;
parameter S2=3'b010;
parameter S3=3'b011;
parameter S4=3'b100;

always@(*)begin
case(state)
S0: next_state = data_in ? S0 : S1;    // 0->S1
S1: next_state = data_in ? S2 : S1;   // 1->S2
S2: next_state = data_in ? S0 : S3;   // 0->S3
S3: next_state = data_in ? S4 : S1;   // 1->S4
S4: next_state = data_in ? S0 : S3; 
default: next_state=S0;
endcase
end

always@(posedge clk or negedge nreset)begin
if(!nreset)state<=S0;
else if(en_addr)state<=next_state;  
end

assign count_en=(state==S4);      
endmodule
```

### 5.【行为级模拟结果】（5分）

请给出上述自动机的行为级模拟结果图。要求：1）时钟周期为10ns；2）复位信号采用高电平有效，保持10个周期；3）至少模拟20个周期。模拟图中需要给出：时钟信号，复位信号，存储器地址，存储器读出的数据，状态值，序列计数值等。

我在写代码的时候，是设定assign count_en=(state==S4)，所以可以看到，必须在state成为4后的下一个周期，时钟上升沿时count才会增加。这符合moore型有限状态机的输出特点。

之后我修改为了assign count_en=(next_state==S4)，然后这样只要state显示是S4，count就会立刻增加1。由于next_state是由当前状态与当前输入有关，所以此时的状态机本质上由moore型转换为了mealy型。

在之前的设计中，我并没有考虑周期结束后时序机不断循环读入地址上的数据的问题，而经过修改后，最终模拟的结果如上图。上图实现的是一个mealy型时序机。

### 6.【连接7段数码管在电路板上实现】（5分）

将序列检测器的计数值输出到最低一个7段数码管，以BTNU作为复位信号。上电后，系统自动从存储器中读出数据并显示结果。请给出实验照片。

## 附录

### Lab4顶层模块代码（如何避免无限循环）

```verilog
module seq_decector_board(input clk,input nreset,output[6:0]seg,output dp,output[3:0]an);
    wire[3:0]addr_counter;
    wire data_out;
    wire en_addr;
    wire count_en;
    wire[3:0]counter_value;
    reg once_more;
    reg cycle_done;  // 标记地址周期是否完成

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
    
    // 控制cycle_done和once_more
    always @(posedge clk or negedge nreset) begin
        if (!nreset) begin
            cycle_done <= 0;
            once_more <= 0;
        end else begin
            // 当地址到达15且使能有效时，标记周期完成
            if (addr_counter == 15 && en_addr) begin
                cycle_done <= 1;
            end
            // 允许最后一个周期
            once_more <= (addr_counter == 15) && en_addr;
        end
    end
    
    // 地址使能条件：未完成周期时允许递增
    assign en_addr = !cycle_done;
    
    // 扩展状态机使能，包含最后一个周期
    wire en_fsm = en_addr || once_more;
    
    seq_detector_fsm fsm_inst(
        .clk(clk),
        .nreset(nreset),
        .data_in(data_out),
        .en_addr(en_fsm),  // 使用扩展后的使能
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
```
