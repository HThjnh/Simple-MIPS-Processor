module IMEM32bit (
	input [5-1:0] addr,               
	output reg [31:0] q             		// Đầu ra là dữ liệu 32-bit
);

	reg [31:0] rom[0:4];            		// ROM với 5 phần tử, mỗi phần tử 32-bit

	initial begin
		$readmemb("binary2.txt", rom); 	// Nạp dữ liệu từ file binary.txt
	end

	always @(addr) begin
		 q = rom[addr[4:2]]; 				// Chỉ số ROM được tính bằng addr chia 4
	end

endmodule
