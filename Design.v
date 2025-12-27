module AMBA_APB (
    input  bit        PSEL,
    input  bit        PENABLE,
    input  bit [31:0] PADDR,
    input  bit        PWRITE,
    input  bit [31:0] PWDATA,
    input  bit        PCLK,
    input  bit        PRESETn,   
    output reg [31:0] PRDATA,
    output reg        PREADY
);

 
  parameter IDLE   = 2'b00;
  parameter SETUP  = 2'b01;
  parameter ACCESS = 2'b10;

  reg [1:0] ps, ns;
  reg [31:0] mem [0:31];   

  
  always @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn)
      ps <= IDLE;
    else
      ps <= ns;
  end

  
  always @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn) begin
      PREADY <= 0;
      PRDATA <= 0;
    end else begin
      case (ps)
        IDLE: begin
          PREADY <= 0;
        end

        SETUP: begin
          PREADY <= 0; 
        end

        ACCESS: begin
          
          PREADY <= 1;

          if (PWRITE)
            mem[PADDR] <= PWDATA;  
          else
            PRDATA <= mem[PADDR];
        end
      endcase
    end
  end

  
  always @(*) begin
    ns = ps; 
    case (ps)
      IDLE: begin
        if (PSEL && !PENABLE)
          ns = SETUP;
      end

      SETUP: begin
        if (PSEL && PENABLE)
          ns = ACCESS;
        else if (!PSEL)
          ns = IDLE;
      end

      ACCESS: begin
        if (!PSEL)
          ns = IDLE;
        else if (PSEL && !PENABLE)
          ns = SETUP; 
      end
    endcase
  end

endmodule

