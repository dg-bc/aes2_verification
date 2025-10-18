module op_clk_gated(
input wire clk,
input wire [1:0] op,
output wire key_expand_clk,
output wire encrypt_clk,
output wire decrypt_clk,
input wire rst_n
);

  //----Code starts here: integrated by Robei-----
    reg key_expand_en_sync, encrypt_en_sync, decrypt_en_sync;

    reg key_expand_en, encrypt_en, decrypt_en;

    always @ (posedge clk or negedge rst_n)
        begin 
        if (!rst_n) begin
            key_expand_en_sync <= 0;
            encrypt_en_sync    <= 0;
            decrypt_en_sync    <= 0;
        end else begin
            case (op)
                2'b01: begin
                    key_expand_en_sync    <= 1;
                    encrypt_en_sync       <= 0;
                    decrypt_en_sync       <= 0;
                end  
                2'b10: begin
                    key_expand_en_sync    <= 0;
                    encrypt_en_sync       <= 1;
                    decrypt_en_sync       <= 0;
                end 
                2'b11: begin
                    key_expand_en_sync    <= 0;
                    encrypt_en_sync       <= 0;
                    decrypt_en_sync       <= 1;
                end 
                default: begin
                    key_expand_en_sync <= 0;
                    encrypt_en_sync    <= 0;
                    decrypt_en_sync    <= 0;
                end
            endcase 
        end
    end

    always@(negedge clk or negedge rst_n)begin
        if(!rst_n)begin
            key_expand_en  <= 0;
            encrypt_en    <= 0;
            decrypt_en    <= 0;
        end else begin
            key_expand_en <= key_expand_en_sync ;
            encrypt_en    <= encrypt_en_sync    ;
            decrypt_en    <= decrypt_en_sync    ;
        end
    end
  
    assign key_expand_clk   = key_expand_en ? clk : 1'b0;
    assign encrypt_clk      = encrypt_en ? clk : 1'b0;
    assign decrypt_clk      = decrypt_en ? clk : 1'b0;
endmodule    //op_clk_gated
