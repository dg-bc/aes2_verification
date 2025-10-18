`timescale 1ps / 1ps

module tb_aes_apb_slave();

// ===== Ê±ÖÓºÍ¸´Î»ÐÅºÅ =====
reg PCLK;
reg PRESETn;

// ===== APB½Ó¿ÚÐÅºÅ =====
reg PSEL;
reg PENABLE;
reg PWRITE;
reg [31:0] PADDR;
reg [31:0] PWDATA;
wire [31:0] PRDATA;
wire PREADY;
wire PSLVERR;


// ===== µØÖ·²ÎÊý =====
localparam IV_BASE      = 32'h0000_0000; // iv¼Ä´æÆ÷µØÖ·
localparam INPUT_BASE   = 32'h0000_0010; // ÊäÈë»ùµØÖ·
localparam OUTPUT_BASE  = 32'h0000_0020; // Êä³ö»ùµØÖ·
localparam CONTROL_ADDR = 32'h0000_0030; // ¿ØÖÆ¼Ä´æÆ÷µØÖ·
localparam KEY_BASE     = 32'h0000_0040; // ÊäÈë»ùµØÖ·

// ===== ²âÊÔ²ÎÊý =====
parameter [127:0] KEY128 =  128'h2b7e1516_28aed2a6_abf71588_09cf4f3c;
parameter [191:0] KEY192 =  192'h8e73b0f7_da0e6452_c810f32b_809079e5_62f8ead2_522c6b7b;
parameter [255:0] KEY256 =  256'h603deb10_15ca71be_2b73aef0_857d7781_1f352c07_3b6108d7_2d9810a3_0914dff4;

//8e73b0f7da0e6452c810f32b809079e562f8ead2522c6b7b
//603deb1015ca71be2b73aef0857d77811f352c073b6108d72d9810a30914dff4


// === ecb ===
parameter ECB_PLAINTEXT_1         = 128'h12345678_9abcdef0_12345678_9abcdef0;
parameter ECB_BIT128_CYPHERTEXT_1 = 128'h3321df31_c431ff1e_2826aa75_bccab3f1;
parameter ECB_BIT192_CYPHERTEXT_1 = 128'h27B1FCB9_B8F5FA8E_733B02D3_91B23B46;
parameter ECB_BIT256_CYPHERTEXT_1 = 128'hFED3B66B_9C2204BA_AC623EAA_25B10626;


parameter ECB_NIST_PLAINTEXT__1 = 128'h6BC1BEE2_2E409F96_E93D7E11_7393172A;
parameter ECB_NIST_PLAINTEXT__2 = 128'hAE2D8A57_1E03AC9C_9EB76FAC_45AF8E51;
parameter ECB_NIST_PLAINTEXT__3 = 128'h30C81C46_A35CE411_E5FBC119_1A0A52EF;
parameter ECB_NIST_PLAINTEXT__4 = 128'hF69F2445_DF4F9B17_AD2B417B_E66C3710;



// 6BC1BEE2 2E409F96 E93D7E11 7393172A
// AE2D8A57 1E03AC9C 9EB76FAC 45AF8E51
// 30C81C46 A35CE411 E5FBC119 1A0A52EF
// F69F2445 DF4F9B17 AD2B417B E66C3710

// 6BC1BEE22E409F96E93D7E117393172AAE2D8A571E03AC9C9EB76FAC45AF8E5130C81C46A35CE411E5FBC1191A0A52EFF69F2445DF4F9B17AD2B417BE66C3710

parameter ECB_NIST_BIT128_CYPHERTEXT_1 = 128'h3AD77BB4_0D7A3660_A89ECAF3_2466EF97;
parameter ECB_NIST_BIT128_CYPHERTEXT_2 = 128'hF5D3D585_03B9699D_E785895A_96FDBAAF;
parameter ECB_NIST_BIT128_CYPHERTEXT_3 = 128'h43B1CD7F_598ECE23_881B00E3_ED030688;
parameter ECB_NIST_BIT128_CYPHERTEXT_4 = 128'h7B0C785E_27E8AD3F_82232071_04725DD4;

parameter ECB_NIST_BIT192_CYPHERTEXT_1 = 128'hBD334F1D_6E45F25F_F712A214_571FA5CC;
parameter ECB_NIST_BIT192_CYPHERTEXT_2 = 128'h97410484_6D0AD3AD_7734ECB3_ECEE4EEF;
parameter ECB_NIST_BIT192_CYPHERTEXT_3 = 128'hEF7AFD22_70E2E60A_DCE0BA2F_ACE6444E;
parameter ECB_NIST_BIT192_CYPHERTEXT_4 = 128'h9A4B41BA_738D6C72_FB166916_03C18E0E;

parameter ECB_NIST_BIT256_CYPHERTEXT_1 = 128'hF3EED1BD_B5D2A03C_064B5A7E_3DB181F8   ;
parameter ECB_NIST_BIT256_CYPHERTEXT_2 = 128'h591CCB10_D410ED26_DC5BA74A_31362870;
parameter ECB_NIST_BIT256_CYPHERTEXT_3 = 128'hB6ED21B9_9CA6F4F9_F153E7B1_BEAFED1D;
parameter ECB_NIST_BIT256_CYPHERTEXT_4 = 128'h23304B7A_39F9F3FF_067D8D8F_9E24ECC7;

// cbc
//     6BC1BEE2 2E409F96 E93D7E11 7393172A AE2D8A57 1E03AC9C 9EB76FAC 45AF8E51 30C81C46 A35CE411 E5FBC119 1A0A52EF F69F2445 DF4F9B17 AD2B417B E66C3710  
// 192 BD334F1D 6E45F25F F712A214 571FA5CC 97410484 6D0AD3AD 7734ECB3 ECEE4EEF EF7AFD22 70E2E60A DCE0BA2F ACE6444E 9A4B41BA 738D6C72 FB166916 03C18E0E
// 256 F3EED1BD B5D2A03C 064B5A7E 3DB181F8 591CCB10 D410ED26 DC5BA74A 31362870 B6ED21B9 9CA6F4F9 F153E7B1 BEAFED1D 23304B7A 39F9F3FF 067D8D8F 9E24ECC7


// === cbc ===
parameter CBC_PLAINTEXT_1   = 128'h12345678_9abcdef0_12345678_9abcdef0;
parameter CBC_CYPHERTEXT_1  = 128'h68087A44_6A346CD0_CC8FDCEB_C0DF0A9F;
parameter IV_1              = 128'h00010203_04050607_08090A0B_0C0D0E0F;

parameter CBC_NIST_PLAINTEXT__1 = 128'h6BC1BEE2_2E409F96_E93D7E11_7393172A; 
parameter CBC_NIST_PLAINTEXT__2 = 128'hAE2D8A57_1E03AC9C_9EB76FAC_45AF8E51; 
parameter CBC_NIST_PLAINTEXT__3 = 128'h30C81C46_A35CE411_E5FBC119_1A0A52EF; 
parameter CBC_NIST_PLAINTEXT__4 = 128'hF69F2445_DF4F9B17_AD2B417B_E66C3710;

parameter CBC_NIST_BIT128_CYPHERTEXT_1 = 128'h7649ABAC_8119B246_CEE98E9B_12E9197D; 
parameter CBC_NIST_BIT128_CYPHERTEXT_2 = 128'h5086CB9B_507219EE_95DB113A_917678B2; 
parameter CBC_NIST_BIT128_CYPHERTEXT_3 = 128'h73BED6B8_E3C1743B_7116E69E_22229516; 
parameter CBC_NIST_BIT128_CYPHERTEXT_4 = 128'h3FF1CAA1_681FAC09_120ECA30_7586E1A7;  

parameter CBC_NIST_BIT192_CYPHERTEXT_1 = 128'h4F021DB2_43BC633D_7178183A_9FA071E8; 
parameter CBC_NIST_BIT192_CYPHERTEXT_2 = 128'hB4D9ADA9_AD7DEDF4_E5E73876_3F69145A; 
parameter CBC_NIST_BIT192_CYPHERTEXT_3 = 128'h571B2420_12FB7AE0_7FA9BAAC_3DF102E0; 
parameter CBC_NIST_BIT192_CYPHERTEXT_4 = 128'h08B0E279_88598881_D920A9E6_4F5615CD;  

parameter CBC_NIST_BIT256_CYPHERTEXT_1 = 128'hF58C4C04_D6E5F1BA_779EABFB_5F7BFBD6; 
parameter CBC_NIST_BIT256_CYPHERTEXT_2 = 128'h9CFC4E96_7EDB808D_679F777B_C6702C7D; 
parameter CBC_NIST_BIT256_CYPHERTEXT_3 = 128'h39F23369_A9D9BACF_A530E263_04231461; 
parameter CBC_NIST_BIT256_CYPHERTEXT_4 = 128'hB2EB05E2_C39BE9FC_DA6C1907_8C6A9D1B;  

// cbc
//     6BC1BEE2 2E409F96 E93D7E11 7393172A AE2D8A57 1E03AC9C 9EB76FAC 45AF8E51 30C81C46 A35CE411 E5FBC119 1A0A52EF F69F2445 DF4F9B17 AD2B417B E66C3710
// 192 4F021DB2 43BC633D 7178183A 9FA071E8 B4D9ADA9 AD7DEDF4 E5E73876 3F69145A 571B2420 12FB7AE0 7FA9BAAC 3DF102E0 08B0E279 88598881 D920A9E6 4F5615CD
// 256 F58C4C04 D6E5F1BA 779EABFB 5F7BFBD6 9CFC4E96 7EDB808D 679F777B C6702C7D 39F23369 A9D9BACF A530E263 04231461 B2EB05E2 C39BE9FC DA6C1907 8C6A9D1B

// === ctr ===
parameter IC_1                  = 128'hF0F1F2F3_F4F5F6F7_F8F9FAFB_FCFDFEFF;

parameter CTR_NIST_PLAINTEXT__1 = 128'h6BC1BEE2_2E409F96_E93D7E11_7393172A; 
parameter CTR_NIST_PLAINTEXT__2 = 128'hAE2D8A57_1E03AC9C_9EB76FAC_45AF8E51; 
parameter CTR_NIST_PLAINTEXT__3 = 128'h30C81C46_A35CE411_E5FBC119_1A0A52EF; 
parameter CTR_NIST_PLAINTEXT__4 = 128'hF69F2445_DF4F9B17_AD2B417B_E66C3710; 

parameter CTR_NIST_BIT128_CYPHERTEXT_1 = 128'h874D6191_B620E326_1BEF6864_990DB6CE; 
parameter CTR_NIST_BIT128_CYPHERTEXT_2 = 128'h9806F66B_7970FDFF_8617187B_B9FFFDFF; 
parameter CTR_NIST_BIT128_CYPHERTEXT_3 = 128'h5AE4DF3E_DBD5D35E_5B4F0902_0DB03EAB; 
parameter CTR_NIST_BIT128_CYPHERTEXT_4 = 128'h1E031DDA_2FBE03D1_792170A0_F3009CEE; 

parameter CTR_NIST_BIT192_CYPHERTEXT_1 = 128'h1ABC9324_17521CA2_4F2B0459_FE7E6E0B; 
parameter CTR_NIST_BIT192_CYPHERTEXT_2 = 128'h090339EC_0AA6FAEF_D5CCC2C6_F4CE8E94; 
parameter CTR_NIST_BIT192_CYPHERTEXT_3 = 128'h1E36B26B_D1EBC670_D1BD1D66_5620ABF7; 
parameter CTR_NIST_BIT192_CYPHERTEXT_4 = 128'h4F78A7F6_D2980958_5A97DAEC_58C6B050;  

parameter CTR_NIST_BIT256_CYPHERTEXT_1 = 128'h601EC313_775789A5_B7A7F504_BBF3D228; 
parameter CTR_NIST_BIT256_CYPHERTEXT_2 = 128'hF443E3CA_4D62B59A_CA84E990_CACAF5C5; 
parameter CTR_NIST_BIT256_CYPHERTEXT_3 = 128'h2B0930DA_A23DE94C_E87017BA_2D84988D; 
parameter CTR_NIST_BIT256_CYPHERTEXT_4 = 128'hDFC9C58D_B67AADA6_13C2DD08_457941A6;  
// ctr
//     6BC1BEE2 2E409F96 E93D7E11 7393172A AE2D8A57 1E03AC9C 9EB76FAC 45AF8E51 30C81C46 A35CE411 E5FBC119 1A0A52EF F69F2445 DF4F9B17 AD2B417B E66C3710
// 192 601EC313 775789A5 B7A7F504 BBF3D228 F443E3CA 4D62B59A CA84E990 CACAF5C5 2B0930DA A23DE94C E87017BA 2D84988D DFC9C58D B67AADA6 13C2DD08 457941A6
// 256 1ABC9324 17521CA2 4F2B0459 FE7E6E0B 090339EC 0AA6FAEF D5CCC2C6 F4CE8E94 1E36B26B D1EBC670 D1BD1D66 5620ABF7 4F78A7F6 D2980958 5A97DAEC 58C6B050

// ===== ÊµÀý»¯DUT =====
aes_apb_slave dut (
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .PENABLE(PENABLE),
    .PSEL(PSEL),
    .PWRITE(PWRITE),
    .PADDR(PADDR),
    .PWDATA(PWDATA),
    .PRDATA(PRDATA),
    .PREADY(PREADY),
    .PSLVERR(PSLVERR)
);

// ===== Ê±ÖÓÉú³É =====
initial begin
    PCLK = 0;
    forever #10 PCLK = ~PCLK; // 20nsÖÜÆÚ (50MHz)
end

// -- ¸´Î»ÈÎÎñ --
task reset;
    begin
        PRESETn = 0;
        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;
        PADDR = 0;
        PWDATA = 0;
        #100;
        PRESETn = 1;
        #20;
    end
endtask

// =================================================================================
// ====£¨ÒÑ¸ü¸Ä/vivado+/robei+£©todo¸Ä²âÊÔtask£¬ÔÚ·ÇreadyµÄclkÉÏÉýÑØ½µÏÂÀ´PSELºÍPENABLE
// =================================================================================
// -- APBÐ´ÈëÈÎÎñ --
task apb_write;
    input [31:0] addr;
    input [31:0] data;
    begin
        // Setup Phase
        @(posedge PCLK);    // ¶ÔÆëÊ±ÖÓ±ßÑØ
        PSEL    <=  1;         
        PENABLE <=  0;
        PWRITE  <=  1;      // write operation
        PADDR   <=  addr;

        // put data on DataBus
        PWDATA  <=  data;

        // Access Phase
        @(posedge PCLK);
        PENABLE <=  1;         

        // Wait for completion
        while(PREADY !== 1) begin
            @(posedge PCLK);  // Maintain current state until ready
        end
        // Cleanup on next clock
        @(posedge PCLK);
        PSEL    <= 0;         // ½áÊø´«Êä
        PENABLE <= 0;
    end
endtask

// =================================================================================
// ====£¨ÒÑ¸ü¸Ä/vivado+/robei+£©todo¸Ä²âÊÔtask£¬ÔÚ·ÇreadyµÄclkÉÏÉýÑØ½µÏÂÀ´PSELºÍPENABLE
// =================================================================================
// -- APB¶Á³öÈÎÎñ --
task apb_read;
    input [31:0] addr;
    output reg [31:0] data;
    begin
        // Setup Phase
        @(posedge PCLK);
        PSEL    <= 1;
        PENABLE <= 0;
        PWRITE  <= 0;  // Read operation
        PADDR   <= addr;
        
        // Access Phase
        @(posedge PCLK);
        PENABLE <= 1;
        
        // Wait for completion
        while(PREADY !== 1) begin
            @(posedge PCLK);  // Maintain current state until ready
        end
        
        // Capture data at transfer completion
        data = PRDATA;
        
        // Cleanup on next clock
        @(posedge PCLK);
        PSEL    <= 0;
        PENABLE <= 0;
    end
endtask

// ====== ²âÊÔ¼Ä´æÆ÷¶ÁÐ´ ======
task test_register_rw(
    input [255:0] key,        // Ô¿
    input [127:0] text,       // ÎÄ
    input [127:0] iv,         // IV
    input [31:0 ] ctr_data,   // ¿ØÖÆ¼Ä´æÆ÷
    input [31:0 ] str_data    // ×´Ì¬¼Ä´æÆ÷ 
    );
    reg local_pass;            // ¾Ö²¿²âÊÔÍ¨¹ý±êÖ¾
    reg [31:0] read_data;
    begin
        reset();
        local_pass = 1'b1;     // ³õÊ¼»¯¾Ö²¿²âÊÔ±êÖ¾
        $display("===== ²âÊÔ1: ¼Ä´æÆ÷¶ÁÐ´²âÊÔ (ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, text);
        
        // ----- ÃÜÔ¿¼Ä´æÆ÷²âÊÔ -----
        // Ð´ÈëÃÜÔ¿
        apb_write(KEY_BASE + 32'h0000_0000, key[255:224]);
        apb_write(KEY_BASE + 32'h0000_0004, key[223:192]);
        apb_write(KEY_BASE + 32'h0000_0008, key[191:160]);
        apb_write(KEY_BASE + 32'h0000_000C, key[159:128]);
        apb_write(KEY_BASE + 32'h0000_0010, key[127:96]);
        apb_write(KEY_BASE + 32'h0000_0014, key[95:64]);
        apb_write(KEY_BASE + 32'h0000_0018, key[63:32]);
        apb_write(KEY_BASE + 32'h0000_001C, key[31:0]);
        
        // ¶ÁÈ¡²¢ÑéÖ¤ÃÜÔ¿
        apb_read(KEY_BASE + 32'h0000_0000, read_data);
        if (read_data !== key[255:224]) begin
            $error("ÃÜÔ¿[255:224] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[255:224]);
            local_pass = 1'b0;
        end
        
        apb_read(KEY_BASE + 32'h0000_0004, read_data);
        if (read_data !== key[223:192]) begin
            $error("ÃÜÔ¿[223:192] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[223:192]);
            local_pass = 1'b0;
        end
        
        apb_read(KEY_BASE + 32'h0000_0008, read_data);
        if (read_data !== key[191:160]) begin
            $error("ÃÜÔ¿[191:160] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[191:160]);
            local_pass = 1'b0;
        end
        apb_read(KEY_BASE + 32'h0000_000C, read_data);
        if (read_data !== key[159:128]) begin
            $error("ÃÜÔ¿[159:128] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[159:128]);
            local_pass = 1'b0;
        end
        // ¶ÁÈ¡²¢ÑéÖ¤ÃÜÔ¿
        apb_read(KEY_BASE + 32'h0000_0010, read_data);
        if (read_data !== key[127:96]) begin
            $error("ÃÜÔ¿[127:96] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[127:96]);
            local_pass = 1'b0;
        end
        
        apb_read(KEY_BASE + 32'h0000_0014, read_data);
        if (read_data !== key[95:64]) begin
            $error("ÃÜÔ¿[95:64] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[95:64]);
            local_pass = 1'b0;
        end
        
        apb_read(KEY_BASE + 32'h0000_0018, read_data);
        if (read_data !== key[63:32]) begin
            $error("ÃÜÔ¿[63:32] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[63:32]);
            local_pass = 1'b0;
        end
        apb_read(KEY_BASE + 32'h0000_001C, read_data);
        if (read_data !== key[31:0]) begin
            $error("ÃÜÔ¿[31:0] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, key[31:0]);
            local_pass = 1'b0;
        end

        if(local_pass) $display("ÃÜÔ¿¼Ä´æÆ÷²âÊÔ: Í¨¹ý");
        else $error("ÃÜÔ¿¼Ä´æÆ÷²âÊÔ: Ê§°Ü");
        
        // ----- Ã÷ÎÄ¼Ä´æÆ÷²âÊÔ -----
        // Ð´ÈëÃ÷ÎÄ
        apb_write(INPUT_BASE + 32'h0000_0000, text[127:96]);
        apb_write(INPUT_BASE + 32'h0000_0004, text[95:64]);
        apb_write(INPUT_BASE + 32'h0000_0008, text[63:32]);
        apb_write(INPUT_BASE + 32'h0000_000C, text[31:0]);
        
        // ¶ÁÈ¡²¢ÑéÖ¤Ã÷ÎÄ
        apb_read(INPUT_BASE + 32'h0000_0000, read_data);
        if (read_data !== text[127:96]) begin
            $error("ÎÄ[127:96] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, text[127:96]);
            local_pass = 1'b0;
        end
        
        apb_read(INPUT_BASE + 32'h0000_0004, read_data);
        if (read_data !== text[95:64]) begin
            $error("ÎÄ[95:64] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, text[95:64]);
            local_pass = 1'b0;
        end
        
        apb_read(INPUT_BASE + 32'h0000_0008, read_data);
        if (read_data !== text[63:32]) begin
            $error("ÎÄ[63:32] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, text[63:32]);
            local_pass = 1'b0;
        end
        
        apb_read(INPUT_BASE + 32'h0000_000C, read_data);
        if (read_data !== text[31:0]) begin
            $error("ÎÄ[31:0] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, text[31:0]);
            local_pass = 1'b0;
        end
        
        if(local_pass) $display("ÎÄ¼Ä´æÆ÷²âÊÔ: Í¨¹ý");
        else begin
            $error("ÎÄ¼Ä´æÆ÷²âÊÔ: Ê§°Ü");
            $display("Ô¤ÆÚÖµ: %h %h %h %h", 
                    text[127:96], text[95:64], 
                    text[63:32], text[31:0]);
        end

        // ----- IV¼Ä´æÆ÷²âÊÔ -----
        // Ð´ÈëÃ÷ÎÄ
        apb_write(IV_BASE + 32'h0000_0000, iv[127:96]);
        apb_write(IV_BASE + 32'h0000_0004, iv[95:64]);
        apb_write(IV_BASE + 32'h0000_0008, iv[63:32]);
        apb_write(IV_BASE + 32'h0000_000C, iv[31:0]);
        
        // ¶ÁÈ¡²¢ÑéÖ¤Ã÷ÎÄ
        apb_read(IV_BASE + 32'h0000_0000, read_data);
        if (read_data !== iv[127:96]) begin
            $error("ÎÄ[127:96] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, iv[127:96]);
            local_pass = 1'b0;
        end
        
        apb_read(IV_BASE + 32'h0000_0004, read_data);
        if (read_data !== iv[95:64]) begin
            $error("ÎÄ[95:64] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, iv[95:64]);
            local_pass = 1'b0;
        end
        
        apb_read(IV_BASE + 32'h0000_0008, read_data);
        if (read_data !== iv[63:32]) begin
            $error("ÎÄ[63:32] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, iv[63:32]);
            local_pass = 1'b0;
        end
        
        apb_read(IV_BASE + 32'h0000_000C, read_data);
        if (read_data !== iv[31:0]) begin
            $error("ÎÄ[31:0] ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, iv[31:0]);
            local_pass = 1'b0;
        end
        
        if(local_pass) $display("IV¼Ä´æÆ÷²âÊÔ: Í¨¹ý");
        else begin
            $error("IV¼Ä´æÆ÷²âÊÔ: Ê§°Ü");
            $display("Ô¤ÆÚÖµ: %h %h %h %h", 
                    iv[127:96], iv[95:64], 
                    iv[63:32], iv[31:0]);
        end

                                /*|   8|   7|   6|    5|  4|  3|  2|  1|    0|*/
                                /*|busy|done|key_length|_mode__|__op___|start|*/
        apb_write(CONTROL_ADDR,ctr_data);
        apb_read(CONTROL_ADDR,read_data);
        if(read_data != {25'h0,ctr_data[6:0]})begin
            $error("¿ØÖÆ¼Ä´æÆ÷ ´íÎó: ¶Á»ØÖµ=%h, ÆÚÍûÖµ=%h", read_data, {25'h0,ctr_data[6:0]});
            local_pass = 1'b0;
        end

        if(local_pass) $display("¿ØÖÆ¼Ä´æÆ÷²âÊÔ: Í¨¹ý");
        else begin
            $error("¿ØÖÆ¼Ä´æÆ÷²âÊÔ: Ê§°Ü");
            $display("Ô¤ÆÚÖµ: %h", {25'h0,ctr_data[6:0]});
        end
        
        if(local_pass)  $display("¼Ä´æÆ÷¶ÁÐ´²âÊÔ: Í¨¹ý");
        else            $error("¼Ä´æÆ÷¶ÁÐ´²âÊÔ: Ê§°Ü");
    end
endtask

// -- ÂÖÑ¯µÈ´ý --
task poll_done;
    output reg done_flag;
    reg [31:0] read_data;
    begin
        done_flag = 0;
        while(!done_flag) begin
            apb_read(CONTROL_ADDR+32'h04, read_data);
            if(read_data[1] === 1'b1) begin
                $display("¼ì²âµ½Íê³É±êÖ¾");
                done_flag = 1;
            end
            else begin
                @(posedge PCLK); // µÈ´ýÒ»ÅÄ
            end
        end
    end
endtask
 
// -- ÅäÖÃÃÜÔ¿ --
task set_key(
    input [255:0] key, // Ô¿
    input [1  :0] key_length
    );
    reg done_flag;
    begin
        apb_write(KEY_BASE + 32'h0000_0000, key[255:224]);
        apb_write(KEY_BASE + 32'h0000_0004, key[223:192]);
        apb_write(KEY_BASE + 32'h0000_0008, key[191:160]);
        apb_write(KEY_BASE + 32'h0000_000C, key[159:128]);
        apb_write(KEY_BASE + 32'h0000_0010, key[127:96] );
        apb_write(KEY_BASE + 32'h0000_0014, key[95:64]  );
        apb_write(KEY_BASE + 32'h0000_0018, key[63:32]  );
        apb_write(KEY_BASE + 32'h0000_001C, key[31:0]   );
        // --- Æô¶¯ÃÜÔ¿À©Õ¹ ---
                        // bit1: ²Ù×÷×Ö(|0NONE|1key_expand|0enc|1dec|)
                        // bit2: ²Ù×÷×Ö(|0____|0__________|1___|1___|)
                        // bit3: Ä£Ê½×Ö(|0ECB|1CBC|0CTR|1NONE|)
                        // bit4: Ä£Ê½×Ö(|0___|0___|1___|1____|)
                        // bit5: ÃÜÔ¿³¤¶È(|0_BIT128|1_BIT192|0_BIT256|1_NONE|)
                        // bit6: ÃÜÔ¿³¤¶È(|0_______|0_______|1_______|1_____|)
                           /*|   8|   7|   6|    5|  4|  3|  2|  1|    0|*/
                           /*|busy|done|key_length|_mode__|__op___|start|*/
        apb_write(CONTROL_ADDR+32'h00, {25'h0, key_length,2'b00,  2'b01, 1'b0 }); 
        apb_write(CONTROL_ADDR+32'h04, {31'h0, 1'b1 }); 

        // ---ÂÖÑ¯×´Ì¬¼Ä´æÆ÷µÈ´ýÍê³É---
        poll_done(done_flag);
        $display("key_expand done");
    end
endtask
// -- ÅäÖÃiv --
task set_iv(
    input [127:0] iv
    );
    begin
        apb_write(IV_BASE + 32'h0000_0000, iv[127:96]);
        apb_write(IV_BASE + 32'h0000_0004, iv[95:64 ]);
        apb_write(IV_BASE + 32'h0000_0008, iv[63:32 ]);
        apb_write(IV_BASE + 32'h0000_000c, iv[31:0  ]);
        $display("iv_set");
    end
endtask
// -- ÅäÖÃic --
task set_ic(
    input [127:0] iv
    );
    begin
        apb_write(IV_BASE + 32'h0000_0000, iv[127:96]);
        apb_write(IV_BASE + 32'h0000_0004, iv[95:64 ]);
        apb_write(IV_BASE + 32'h0000_0008, iv[63:32 ]);
        apb_write(IV_BASE + 32'h0000_000c, iv[31:0  ]);
        $display("ic_set");
    end
endtask
// -- Ð´ÈëÊý¾Ý --
task write_text(
    input [127:0] in_text
    );
    begin
        apb_write(INPUT_BASE + 32'h0000_0000, in_text[127:96]);
        apb_write(INPUT_BASE + 32'h0000_0004, in_text[95:64 ]);
        apb_write(INPUT_BASE + 32'h0000_0008, in_text[63:32 ]);
        apb_write(INPUT_BASE + 32'h0000_000C, in_text[31:0  ]);
        $display("write_text_done");
    end
endtask

// -- ÉèÖÃÄ£Ê½ --
task set_mode_op(
    input       enc_dec,
    input [1:0] mode,           // Ä£Ê½Ñ¡Ôñ00ecb¡¢01cbc¡¢10ctr
    input [1:0] key_length   // ³¤¶ÈÑ¡Ôñ00=128¡¢01=192¡¢10=256
    );
    reg done_flag;
    begin
        // ---ÅäÖÃÎª¼Óor½âÃÜ²Ù×÷²¢Æô¶¯---
                        // bit1: ²Ù×÷×Ö(|0NONE|1key_expand|0enc|1dec|)
                        // bit2: ²Ù×÷×Ö(|0____|0__________|1___|1___|)
                        // bit3: Ä£Ê½×Ö(|0ECB|1CBC|0CTR|1NONE|)
                        // bit4: Ä£Ê½×Ö(|0___|0___|1___|1____|)
                        // bit5: ÃÜÔ¿³¤¶È(|0_BIT128|1_BIT192|0_BIT256|1_NONE|)
                        // bit6: ÃÜÔ¿³¤¶È(|0_______|0_______|1_______|1_____|)
                          /*|   8|   7|   6|    5|  4|  3|     2|      1|    0|*/
                          /*|busy|done|key_length|_mode__|______op______|start|*/
        apb_write(CONTROL_ADDR+32'h00, {25'h0,key_length,   mode,{1'b1,enc_dec}, 1'b0}); 
    end
endtask

task start();
    reg done_flag;
    begin
        apb_write(CONTROL_ADDR+32'h04, {31'h0,1'b1}); 
        // ---ÂÖÑ¯×´Ì¬¼Ä´æÆ÷µÈ´ýÍê³É---
        poll_done(done_flag); 
    end
endtask

// -- ¶ÁÈ¡±È¶Ô --
task read_and_compare(
    input [127:0] right_result,
    output enc_dec_pass
    );
    reg [31 :0] read_data;
    reg [31 :0] out0, out1, out2, out3;
    reg [127:0] result;
    begin
        apb_read(OUTPUT_BASE + 32'h0000_0000, read_data); // output0
        out0 = read_data;
        apb_read(OUTPUT_BASE + 32'h0000_0004, read_data); // output1
        out1 = read_data;
        apb_read(OUTPUT_BASE + 32'h0000_0008, read_data); // output2
        out2 = read_data;
        apb_read(OUTPUT_BASE + 32'h0000_000C, read_data); // output3
        out3 = read_data;
        result = {out0, out1, out2, out3};
        
        // ---ÑéÖ¤½á¹û---
        if (result === right_result) begin
            $display("ÃÜÎÄÆ¥Åä: 0x%h", result);
            enc_dec_pass = 1;
        end else begin
            $error("ÃÜÎÄ²»Æ¥Åä!");
            $display("Ô¤ÆÚ: 0x%h", right_result);
            $display("Êµ¼Ê: 0x%h", result);
            enc_dec_pass = 0;
        end
    end
endtask

// -- µ¥¿é[Ð´Èë_Æô¶¯_±È¶Ô] --
task write_process_compare(
    input [127:0] in_text,
    input [127:0] right_result,
    output enc_dec_pass
    );
    begin
        // ---Ð´ÈëÎÄ---
        write_text(in_text);
        // ---Æô¶¯---
        start();
        // ---¶ÁÈ¡ÑéÖ¤½á¹û---
        read_and_compare(right_result, enc_dec_pass);
    end
endtask

// ====== ²âÊÔµ¥¿éÊý¾Ý´¦Àí ======
task test_single_block(
    input   [255:0] key,        // Ô¿
    input   [127:0] iv,         // ³õÊ¼Æ«ÒÆ
    input   [127:0] in_text,    // ÎÄ
    input   [127:0] out_text,   // ÎÄ
    input           enc_dec,    // µÍ¼ÓÃÜ£¬¸ß½âÃÜ
    input   [1:0]   mode,       // Ä£Ê½Ñ¡Ôñ00ecb¡¢01cbc¡¢10ctr
    input   [1:0]   key_length, // ³¤¶ÈÑ¡Ôñ00=128¡¢01=192¡¢10=256
    output          pass
    );
    reg [31:0] read_data;
    reg [31:0] out0, out1, out2, out3;
    reg [127:0] result;
    reg enc_dec_pass;
    reg done_flag;
    begin
        enc_dec_pass = 1'b1;
        reset();
        case({key_length,mode,enc_dec})
            5'b00000: $display("\n===== ²âÊÔ02: 128_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b00001: $display("\n===== ²âÊÔ03: 128_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b00010: $display("\n===== ²âÊÔ04: 128_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b00011: $display("\n===== ²âÊÔ05: 128_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b00100: $display("\n===== ²âÊÔ06: 128_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b00101: $display("\n===== ²âÊÔ07: 128_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b01000: $display("\n===== ²âÊÔ08: 192_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b01001: $display("\n===== ²âÊÔ09: 192_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b01010: $display("\n===== ²âÊÔ10: 192_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b01011: $display("\n===== ²âÊÔ11: 192_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b01100: $display("\n===== ²âÊÔ12: 192_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b01101: $display("\n===== ²âÊÔ13: 192_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b10000: $display("\n===== ²âÊÔ14: 256_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b10001: $display("\n===== ²âÊÔ15: 256_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b10010: $display("\n===== ²âÊÔ16: 256_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b10011: $display("\n===== ²âÊÔ17: 256_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            5'b10100: $display("\n===== ²âÊÔ18: 256_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, in_text);
            5'b10101: $display("\n===== ²âÊÔ19: 256_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, in_text);
            default: $display("\n === start ===");
        endcase
        // ---ÅäÖÃÃÜÔ¿---
        set_key(key,key_length);

        // ---ÅäÖÃiv/ic---
        case (mode)
            2'b01: set_iv(iv);
            2'b10: set_ic(iv);
            default:;
        endcase

        // --- ÉèÖÃÄ£Ê½ ---
        set_mode_op(enc_dec, mode, key_length);

        // Ð´_Æô¶¯_±È¶Ô
        write_process_compare(in_text, out_text, enc_dec_pass);
        
        if(enc_dec_pass)  begin
            pass = 1;
            if(!enc_dec) $display("¼ÓÃÜ²Ù×÷²âÊÔ: Í¨¹ý");
            else        $display("½âÃÜ²Ù×÷²âÊÔ: Í¨¹ý");
        end
        else begin
            pass = 1;
            if(!enc_dec) $error("¼ÓÃÜ²Ù×÷²âÊÔ: Ê§°Ü");
            else        $error("½âÃÜ²Ù×÷²âÊÔ: Ê§°Ü");
        end
    end
endtask

// ====== ²âÊÔ4¿éÊý¾Ý´¦Àí ======
task test_4_block(
    input   [255:0] key,        // Ô¿
    input   [127:0] iv,         // ³õÊ¼Æ«ÒÆ
    input   [127:0] in_text_1,  // ÊäÈë
    input   [127:0] in_text_2,  // ÊäÈë
    input   [127:0] in_text_3,  // ÊäÈë
    input   [127:0] in_text_4,  // ÊäÈë
    input   [127:0] out_text_1, // ½á¹û
    input   [127:0] out_text_2, // ½á¹û
    input   [127:0] out_text_3, // ½á¹û
    input   [127:0] out_text_4, // ½á¹û
    input           enc_dec,    // µÍ¼ÓÃÜ£¬¸ß½âÃÜ
    input   [1:0]   mode,       // Ä£Ê½Ñ¡Ôñ00ecb¡¢01cbc¡¢10ctr
    input   [1:0]   key_length,   // ³¤¶ÈÑ¡Ôñ00=128¡¢01=192¡¢10=256
    output          pass
    );
    reg [31:0] read_data;
    reg [31:0] out0, out1, out2, out3;
    reg [127:0] result;
    reg enc_dec_pass;
    reg done_flag;
    begin
        enc_dec_pass = 1'b1;
        reset();
        case({key_length,mode,enc_dec})
            5'b00000: $display("\n===== ²âÊÔ20: 128_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b00001: $display("\n===== ²âÊÔ21: 128_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b00010: $display("\n===== ²âÊÔ22: 128_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b00011: $display("\n===== ²âÊÔ23: 128_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b00100: $display("\n===== ²âÊÔ24: 128_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b00101: $display("\n===== ²âÊÔ25: 128_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01000: $display("\n===== ²âÊÔ26: 192_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01001: $display("\n===== ²âÊÔ27: 192_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01010: $display("\n===== ²âÊÔ28: 192_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01011: $display("\n===== ²âÊÔ29: 192_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01100: $display("\n===== ²âÊÔ30: 192_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b01101: $display("\n===== ²âÊÔ31: 192_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10000: $display("\n===== ²âÊÔ32: 256_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10001: $display("\n===== ²âÊÔ33: 256_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10010: $display("\n===== ²âÊÔ34: 256_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10011: $display("\n===== ²âÊÔ35: 256_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10100: $display("\n===== ²âÊÔ36: 256_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, Ã÷ÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            5'b10101: $display("\n===== ²âÊÔ37: 256_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ =====(ÃÜÔ¿=%h, ÃÜÎÄ=%h) =====", key, {in_text_1,in_text_2,in_text_3,in_text_4});
            default: $display("\n === start ===");
        endcase
        // ---ÅäÖÃÃÜÔ¿---
        set_key(key,key_length);

        // ---ÅäÖÃiv/ic---
        case (mode)
            2'b01: set_iv(iv);
            2'b10: set_ic(iv);
            default:;
        endcase
        
        // --- ÉèÖÃÄ£Ê½ ---
        set_mode_op(enc_dec, mode, key_length);

        // Ð´_Æô¶¯_±È¶Ô
        write_process_compare(in_text_1, out_text_1, enc_dec_pass);
        write_process_compare(in_text_2, out_text_2, enc_dec_pass);
        write_process_compare(in_text_3, out_text_3, enc_dec_pass);
        write_process_compare(in_text_4, out_text_4, enc_dec_pass);
        
        if(enc_dec_pass)  begin
            pass = 1;
            if(!enc_dec)    $display("Á¬Ðø¼ÓÃÜ²Ù×÷²âÊÔ: Í¨¹ý");
            else            $display("Á¬Ðø½âÃÜ²Ù×÷²âÊÔ: Í¨¹ý");
        end
        else begin
            pass = 0;
            if(!enc_dec)    $error("Á¬Ðø¼ÓÃÜ²Ù×÷²âÊÔ: Ê§°Ü");
            else            $error("Á¬Ðø½âÃÜ²Ù×÷²âÊÔ: Ê§°Ü");
        end
    end
endtask


parameter EMPTY_128 = 128'b0;
parameter ENCRYPT = 0;
parameter DECRYPT = 1;
parameter ECB = 2'b00;
parameter CBC = 2'b01;
parameter CTR = 2'b10;
parameter BIT128 = 2'b00;
parameter BIT192 = 2'b01;
parameter BIT256 = 2'b10;
reg pass;
reg [31:0]test_cnt;
// ===== Ö÷²âÊÔÁ÷³Ì =====
initial begin
    pass = 1;
    test_cnt = 1;
    // ³õÊ¼»¯
    reset();
    
    $display("===== APB AES Slave ²âÊÔ¿ªÊ¼ =====");
        // ===== ²âÊÔ01: ¼Ä´æÆ÷¶ÁÐ´²âÊÔ =====
        test_register_rw(258'hffffffffddddddddccccccccbbbbbbbbaaaaaaaa999999998888888877777777,128'h66666666555555554444444433333333,128'h222222221111111100000000ffffffff,32'h00000002,32'h00000003);/*ÃÜÔ¿£¬´ý´¦ÀíÊý¾Ý£¬¿ØÖÆ¼Ä´æÆ÷*/test_cnt = test_cnt + 1;
    /*----------------------------------------------------------------------------------- µ¥¿é ----------------------------------------------------------------------------------------*/
    // 128~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ02: 128_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  EMPTY_128,  ECB_PLAINTEXT_1,                ECB_BIT128_CYPHERTEXT_1,        ENCRYPT,    ECB,    BIT128,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ03: 128_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  EMPTY_128,  ECB_BIT128_CYPHERTEXT_1,        ECB_PLAINTEXT_1,                DECRYPT,    ECB,    BIT128,     pass);/* ½â */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ04: 128_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  IV_1,       CBC_NIST_PLAINTEXT__1,          CBC_NIST_BIT128_CYPHERTEXT_1,   ENCRYPT,    CBC,    BIT128,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;

        /* ===== ²âÊÔ05: 128_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  IV_1,       CBC_NIST_BIT128_CYPHERTEXT_1,   CBC_NIST_PLAINTEXT__1,          DECRYPT,    CBC,    BIT128,     pass);  /* ½â */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ06: 128_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  IC_1,       CTR_NIST_PLAINTEXT__1,          CTR_NIST_BIT128_CYPHERTEXT_1,   ENCRYPT,    CTR,    BIT128,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ07: 128_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY128,128'b0},  IC_1,       CTR_NIST_BIT128_CYPHERTEXT_1,   CTR_NIST_PLAINTEXT__1,          DECRYPT,    CTR,    BIT128,     pass);  /* ½â */ test_cnt = test_cnt + 1;
    // 192~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ08: 192_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   EMPTY_128,  ECB_PLAINTEXT_1,                ECB_BIT192_CYPHERTEXT_1,        ENCRYPT,    ECB,    BIT192,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ09: 192_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   EMPTY_128,  ECB_BIT192_CYPHERTEXT_1,        ECB_PLAINTEXT_1,                DECRYPT,    ECB,    BIT192,     pass);  /* ½â */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ10: 192_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   IV_1,       CBC_NIST_PLAINTEXT__1,          CBC_NIST_BIT192_CYPHERTEXT_1,   ENCRYPT,    CBC,    BIT192,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;

        /* ===== ²âÊÔ11: 192_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   IV_1,       CBC_NIST_BIT192_CYPHERTEXT_1,   CBC_NIST_PLAINTEXT__1,          DECRYPT,    CBC,    BIT192,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;

        /* ===== ²âÊÔ12: 192_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   IC_1,       CTR_NIST_PLAINTEXT__1,          CTR_NIST_BIT192_CYPHERTEXT_1,   ENCRYPT,    CTR,    BIT192,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;

        /* ===== ²âÊÔ13: 192_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY192,64'b0},   IC_1,       CTR_NIST_BIT192_CYPHERTEXT_1,   CTR_NIST_PLAINTEXT__1,          ENCRYPT,    CTR,    BIT192,     pass);  /* ¼Ó */ test_cnt = test_cnt + 1;
    // 256~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ14: 256_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         EMPTY_128,  ECB_PLAINTEXT_1,                ECB_BIT256_CYPHERTEXT_1,        ENCRYPT,    ECB,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ15: 256_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         EMPTY_128,  ECB_BIT256_CYPHERTEXT_1,        ECB_PLAINTEXT_1,                DECRYPT,    ECB,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ16: 256_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         IV_1,       CBC_NIST_PLAINTEXT__1,          CBC_NIST_BIT256_CYPHERTEXT_1,   ENCRYPT,    CBC,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ17: 256_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         IV_1,       CBC_NIST_BIT256_CYPHERTEXT_1,   CBC_NIST_PLAINTEXT__1,          DECRYPT,    CBC,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ18: 256_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         IC_1,       CTR_NIST_PLAINTEXT__1,          CTR_NIST_BIT256_CYPHERTEXT_1,   ENCRYPT,    CTR,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
    
        /* ===== ²âÊÔ19: 256_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_single_block({KEY256},         IC_1,       CTR_NIST_BIT256_CYPHERTEXT_1,   CTR_NIST_PLAINTEXT__1,          DECRYPT,    CTR,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
    

    /*---------------------------------------------------------------------------------------- 4¿é ----------------------------------------------------------------------------------------*/
    // 128~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ20: 128_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   EMPTY_128,  ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                                    ECB_NIST_BIT128_CYPHERTEXT_1,   ECB_NIST_BIT128_CYPHERTEXT_2,   ECB_NIST_BIT128_CYPHERTEXT_3,   ECB_NIST_BIT128_CYPHERTEXT_4,  
                                            ENCRYPT,    ECB,    BIT128,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ21: 128_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   EMPTY_128,  ECB_NIST_BIT128_CYPHERTEXT_1,   ECB_NIST_BIT128_CYPHERTEXT_2,   ECB_NIST_BIT128_CYPHERTEXT_3,   ECB_NIST_BIT128_CYPHERTEXT_4,  
                                                    ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                            DECRYPT,    ECB,    BIT128,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ22: 128_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   IV_1,       CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,   
                                                    CBC_NIST_BIT128_CYPHERTEXT_1,   CBC_NIST_BIT128_CYPHERTEXT_2,   CBC_NIST_BIT128_CYPHERTEXT_3,   CBC_NIST_BIT128_CYPHERTEXT_4,  
                                            ENCRYPT,    CBC,    BIT128,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ23: 128_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   IV_1,       CBC_NIST_BIT128_CYPHERTEXT_1,   CBC_NIST_BIT128_CYPHERTEXT_2,   CBC_NIST_BIT128_CYPHERTEXT_3,   CBC_NIST_BIT128_CYPHERTEXT_4,
                                                    CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,
                                            DECRYPT,    CBC,    BIT128,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ24: 128_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   IC_1,       CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,   
                                                    CTR_NIST_BIT128_CYPHERTEXT_1,   CTR_NIST_BIT128_CYPHERTEXT_2,   CTR_NIST_BIT128_CYPHERTEXT_3,   CTR_NIST_BIT128_CYPHERTEXT_4,  
                                            ENCRYPT,    CTR,    BIT128,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ25: 128_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY128,128'b0},   IC_1,       CTR_NIST_BIT128_CYPHERTEXT_1,   CTR_NIST_BIT128_CYPHERTEXT_2,   CTR_NIST_BIT128_CYPHERTEXT_3,   CTR_NIST_BIT128_CYPHERTEXT_4,
                                                    CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,
                                            DECRYPT,    CTR,    BIT128,     pass);/* ½â */ test_cnt = test_cnt + 1;
    // 192~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ26: 192_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   EMPTY_128,   ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                                    ECB_NIST_BIT192_CYPHERTEXT_1,   ECB_NIST_BIT192_CYPHERTEXT_2,   ECB_NIST_BIT192_CYPHERTEXT_3,   ECB_NIST_BIT192_CYPHERTEXT_4,  
                                            ENCRYPT,    ECB,    BIT192,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ27: 192_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   EMPTY_128,   ECB_NIST_BIT192_CYPHERTEXT_1,   ECB_NIST_BIT192_CYPHERTEXT_2,   ECB_NIST_BIT192_CYPHERTEXT_3,   ECB_NIST_BIT192_CYPHERTEXT_4,  
                                                    ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                            DECRYPT,    ECB,    BIT192,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ28: 192_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   IV_1,        CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,   
                                                    CBC_NIST_BIT192_CYPHERTEXT_1,   CBC_NIST_BIT192_CYPHERTEXT_2,   CBC_NIST_BIT192_CYPHERTEXT_3,   CBC_NIST_BIT192_CYPHERTEXT_4,  
                                            ENCRYPT,    CBC,    BIT192,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ29: 192_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   IV_1,        CBC_NIST_BIT192_CYPHERTEXT_1,   CBC_NIST_BIT192_CYPHERTEXT_2,   CBC_NIST_BIT192_CYPHERTEXT_3,   CBC_NIST_BIT192_CYPHERTEXT_4,
                                                    CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,
                                            DECRYPT,    CBC,    BIT192,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ30: 192_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   IC_1,        CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,   
                                                    CTR_NIST_BIT192_CYPHERTEXT_1,   CTR_NIST_BIT192_CYPHERTEXT_2,   CTR_NIST_BIT192_CYPHERTEXT_3,   CTR_NIST_BIT192_CYPHERTEXT_4,  
                                            ENCRYPT,    CTR,    BIT192,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ31: 192_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block({KEY192,64'b0},   IC_1,        CTR_NIST_BIT192_CYPHERTEXT_1,   CTR_NIST_BIT192_CYPHERTEXT_2,   CTR_NIST_BIT192_CYPHERTEXT_3,   CTR_NIST_BIT192_CYPHERTEXT_4,
                                                    CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,
                                            DECRYPT,    CTR,    BIT192,     pass);/* ½â */ test_cnt = test_cnt + 1;
    // 256~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ32: 256_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            EMPTY_128,  ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                                    ECB_NIST_BIT256_CYPHERTEXT_1,   ECB_NIST_BIT256_CYPHERTEXT_2,   ECB_NIST_BIT256_CYPHERTEXT_3,   ECB_NIST_BIT256_CYPHERTEXT_4,  
                                            ENCRYPT,    ECB,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ33: 256_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            EMPTY_128,  ECB_NIST_BIT256_CYPHERTEXT_1,   ECB_NIST_BIT256_CYPHERTEXT_2,   ECB_NIST_BIT256_CYPHERTEXT_3,   ECB_NIST_BIT256_CYPHERTEXT_4,  
                                                    ECB_NIST_PLAINTEXT__1,          ECB_NIST_PLAINTEXT__2,          ECB_NIST_PLAINTEXT__3,          ECB_NIST_PLAINTEXT__4,  
                                            DECRYPT,    ECB,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ34: 256_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            IV_1,       CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,   
                                                    CBC_NIST_BIT256_CYPHERTEXT_1,   CBC_NIST_BIT256_CYPHERTEXT_2,   CBC_NIST_BIT256_CYPHERTEXT_3,   CBC_NIST_BIT256_CYPHERTEXT_4,  
                                            ENCRYPT,    CBC,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ35: 256_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            IV_1,       CBC_NIST_BIT256_CYPHERTEXT_1,   CBC_NIST_BIT256_CYPHERTEXT_2,   CBC_NIST_BIT256_CYPHERTEXT_3,   CBC_NIST_BIT256_CYPHERTEXT_4,
                                                    CBC_NIST_PLAINTEXT__1,          CBC_NIST_PLAINTEXT__2,          CBC_NIST_PLAINTEXT__3,          CBC_NIST_PLAINTEXT__4,
                                            DECRYPT,    CBC,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ36: 256_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            IC_1,       CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,   
                                                    CTR_NIST_BIT256_CYPHERTEXT_1,   CTR_NIST_BIT256_CYPHERTEXT_2,   CTR_NIST_BIT256_CYPHERTEXT_3,   CTR_NIST_BIT256_CYPHERTEXT_4,  
                                            ENCRYPT,    CTR,    BIT256,     pass);/* ¼Ó */ test_cnt = test_cnt + 1;
        /* ===== ²âÊÔ37: 256_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
        test_4_block(KEY256,            IC_1,       CTR_NIST_BIT256_CYPHERTEXT_1,   CTR_NIST_BIT256_CYPHERTEXT_2,   CTR_NIST_BIT256_CYPHERTEXT_3,   CTR_NIST_BIT256_CYPHERTEXT_4,
                                                    CTR_NIST_PLAINTEXT__1,          CTR_NIST_PLAINTEXT__2,          CTR_NIST_PLAINTEXT__3,          CTR_NIST_PLAINTEXT__4,
                                            DECRYPT,    CTR,    BIT256,     pass);/* ½â */ test_cnt = test_cnt + 1;
    // ===== ×îÖÕ²âÊÔ½á¹û =====
    if(pass)    $display("\n===== ËùÓÐ²âÊÔ Í¨¹ý =====");
    else        $error("\n===== ËùÓÐ²âÊÔ Ê§°Ü =====");
    $finish;
end

endmodule




    // ===== ²âÊÔ01: ¼Ä´æÆ÷¶ÁÐ´²âÊÔ =====
    /*----------------------------------------------------------------------------------- µ¥¿é ----------------------------------------------------------------------------------------*/
    // 128~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ02: 128_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ03: 128_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ04: 128_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ05: 128_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ06: 128_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ07: 128_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
    // 192~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ08: 192_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ09: 192_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ10: 192_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ11: 192_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ12: 192_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ13: 192_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
    // 256~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ14: 256_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ15: 256_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ16: 256_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ17: 256_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ18: 256_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ19: 256_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
    

    /*--------------------------------------------- 4¿é ---------------------------------------------*/
    // 128~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ20: 128_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ21: 128_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ22: 128_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ23: 128_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ24: 128_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ25: 128_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
    // 192~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ26: 192_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ27: 192_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ28: 192_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ29: 192_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ30: 192_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ31: 192_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */
    // 256~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        /* ===== ²âÊÔ32: 256_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ33: 256_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ34: 256_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ35: 256_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ36: 256_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ ===== */
        /* ===== ²âÊÔ37: 256_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ ===== */






















    
// 128_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ   
// 192_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ 
// 192_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ 
// 192_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ 
// 192_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ 
// 192_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ 
// 192_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ   
// 256_ÃÜÔ¿£¨µ¥¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ 
// 256_ÃÜÔ¿£¨µ¥¿é£©ecb½âÃÜ²Ù×÷²âÊÔ 
// 256_ÃÜÔ¿£¨µ¥¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ 
// 256_ÃÜÔ¿£¨µ¥¿é£©cbc½âÃÜ²Ù×÷²âÊÔ 
// 256_ÃÜÔ¿£¨µ¥¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ 
// 256_ÃÜÔ¿£¨µ¥¿é£©ctr½âÃÜ²Ù×÷²âÊÔ 
// 128_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ
// 128_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ
// 128_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ
// 128_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ
// 128_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ
// 128_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ
// 192_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©ecb¼ÓÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©ecb½âÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©cbc¼ÓÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©cbc½âÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©ctr¼ÓÃÜ²Ù×÷²âÊÔ
// 256_ÃÜÔ¿£¨4¿é£©ctr½âÃÜ²Ù×÷²âÊÔ

