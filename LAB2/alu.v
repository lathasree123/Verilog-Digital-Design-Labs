module alu(input [7:0]a_in,b_in,
           input [3:0]command_in,
	   input oe,
	   output [15:0]d_out);

   parameter 	 ADD  = 4'b0000, // Add two 8 bit numbers a and b.
		 INC  = 4'b0001, // Increment a by 1. 
		 SUB  = 4'b0010, // Subtracts b from a.
		 DEC  = 4'b0011, // Decrement a by 1.
		 MUL  = 4'b0100, // Multiply 4 bit numbers a and b.
		 DIV  = 4'b0101, // Divide a by b.
		 SHL  = 4'b0110, // Shift a to left side by 1 bit.
		 SHR  = 4'b0111, // Shift a to right by 1 bit.
		 AND  = 4'b1000, // Logical AND operation
	         OR   = 4'b1001, // Logical OR operation
		 INV  = 4'b1010, // Logical Negation
		 NAND = 4'b1011, // Bitwise NAND
		 NOR  = 4'b1100, // Bitwise NOR
		 XOR  = 4'b1101, // Bitwise XOR
		 XNOR = 4'b1110, // Bitwise XNOR
		 BUF  = 4'b1111; // BUF

   //Internal variable used during ALU operation
   reg  [15:0]out;


   /*Step1 : Write down the functionality of ALU based on the commands given above.
	        *Use arithmetic and logical operators* */
   always@(command_in)
      begin
	 case(command_in)
            //--------- write the functionality here -------  
             ADD:     out = a_in + b_in;         // Addition
            INC:     out = a_in + 1'b1;         // Increment by 1
            SUB:     out = a_in - b_in;         // Subtraction
            DEC:     out = a_in - 1'b1;         // Decrement by 1
            MUL:     out = a_in * b_in;         // Multiplication
            DIV:     out = a_in / b_in;         // Division
            SHL:     out = a_in << 1;           // Shift Left by 1 bit
            SHR:     out = a_in >> 1;           // Shift Right by 1 bit
            AND:     out = a_in && b_in;        // Logical AND
            OR:      out = a_in || b_in;        // Logical OR
            INV:     out = !a_in;               // Logical Negation
            NAND:    out = ~(a_in & b_in);      // Bitwise NAND
            NOR:     out = ~(a_in | b_in);      // Bitwise NOR
            XOR:     out = a_in ^ b_in;         // Bitwise XOR
            XNOR:    out = ~(a_in ^ b_in);      // Bitwise XNOR
            BUF:     out = a_in;                // Buffer operation
            default: out = 16'b0; 
	 endcase
      end

   //Understand the tri-state logic for actual output
   assign d_out = (oe) ? out : 16'hzzzz;
		
endmodule

