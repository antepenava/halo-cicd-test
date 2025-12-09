-- liquibase formatted sql
-- changeset HALO:1764324697666 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\hash_util.sql
-- sqlcl_snapshot src/database/halo/package_bodies/hash_util.sql:null:3a824f9ec0def3242542105aa8c352209caddb12:create

create or replace package body halo.hash_util is
/******************************************************************************
   NAME:       HASH_UTIL
   PURPOSE:    Hash functions.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.3        2023/10/11  lomaxd     Added full suite of Cryptographic functions.
   1.2        2023/10/11  lomaxd     Added BASE64_ENCODE + BASE64_DECODE.
   1.1        2023/05/25  lomaxd     Moved hash functions from HALO_DB_UTIL into here.
   1.0        2023/03/15  lomaxd     Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** MAIN CODE ***************************************************

   -- Hash Functions
   -- HASH_MD4     CONSTANT PLS_INTEGER := 1;
   -- HASH_MD5     CONSTANT PLS_INTEGER := 2;
   -- HASH_SH1     CONSTANT PLS_INTEGER := 3;
   -- HASH_SH256   CONSTANT PLS_INTEGER := 4;
   -- HASH_SH384   CONSTANT PLS_INTEGER := 5;
   -- HASH_SH512   CONSTANT PLS_INTEGER := 6;

   -- Helpers

    function guid return varchar2 is
    begin
        return sys_guid;
    end guid;

    function str_to_raw (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
      --RETURN UTL_RAW.cast_to_raw(p_In);
        return utl_i18n.string_to_raw(p_in, 'AL32UTF8');
    end str_to_raw;

    function raw_to_str (
        p_in in raw
    ) return varchar2
        deterministic
    is
    begin
        return utl_i18n.raw_to_char(p_in, 'AL32UTF8');
    end raw_to_str;

   -- Hash functions

    function hash_md5 (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_md5
        );
    end hash_md5;

    function hash_clob_md5 (
        p_in in clob
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_md5
        );
    end hash_clob_md5;

    function hash_sha1 (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_sh1
        );
    end hash_sha1;

    function hash_sha256 (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_sh256
        );
    end hash_sha256;

    function hash_sha384 (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_sh384
        );
    end hash_sha384;

    function hash_sha512 (
        p_in in varchar2
    ) return raw
        deterministic
    is
    begin
        return sys.dbms_crypto.hash(
            utl_raw.cast_to_raw(p_in),
            dbms_crypto.hash_sh512
        );
    end hash_sha512;

   -- Encoding

    function base64 (
        p_in in raw
    ) return varchar2
        deterministic
    is
        v_result varchar2(4000 char);
    begin
        if p_in is not null then
            v_result := utl_encode.base64_encode(p_in);
        end if;

        return v_result;
    exception
        when others then
            write_log('BASE64',
                      halo_db_logger.k_ll_error,
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace);
    end base64;

    function base64_encode (
        p_in_blob in blob
    ) return clob
        deterministic
    is
        v_clob clob;
        v_step pls_integer := 12000; -- make sure you set a multiple of 3 not higher than 24573
    begin
        for i in 0..trunc((dbms_lob.getlength(p_in_blob) - 1) / v_step) loop
            v_clob := v_clob
                      || utl_raw.cast_to_varchar2(utl_encode.base64_encode(dbms_lob.substr(p_in_blob, v_step, i * v_step + 1)));
        end loop;

        return v_clob;
    exception
        when others then
            write_log('BASE64_ENCODE',
                      halo_db_logger.k_ll_error,
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace);

            return null;
    end base64_encode;

    function base64_decode (
        p_in_clob clob
    ) return blob
        deterministic
    is

        l_blob   blob;
        l_raw    raw(32767);
        l_amt    number := 7700;
        l_offset number := 1;
        l_temp   varchar2(32767);
    begin
        begin
            dbms_lob.createtemporary(l_blob, false, dbms_lob.call);
            loop
                dbms_lob.read(p_in_clob, l_amt, l_offset, l_temp);
                l_offset := l_offset + l_amt;
                l_raw := utl_encode.base64_decode(utl_raw.cast_to_raw(l_temp));
                dbms_lob.append(l_blob,
                                to_blob(l_raw));
            end loop;

        exception
            when no_data_found then
                null;
            when others then
                raise;
        end;

        return l_blob;
    exception
        when others then
            write_log('BASE64_DECODE',
                      halo_db_logger.k_ll_error,
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace);

            return null;
    end base64_decode;

    function short_hash_byte (
        p_in in varchar2
    ) return varchar2
        deterministic
    is
        v_in varchar2(4000 byte);
    begin
        v_in := to_single_byte(p_in);
        if length(v_in) < 43 then
         -- Return string directly
            return v_in;
        else
         -- Return Base64(SHA256(v_In))
            return base64(hash_sha256(v_in));
        end if;

    end short_hash_byte;

    function short_hash (
        p_in in varchar2
    ) return varchar2
        deterministic
    is
    begin
        if length(p_in) < 90 then
         -- Return string directly
            return p_in;
        else
         -- Return Base64(SHA256(p_In))
            return base64(hash_sha256(p_in));
        end if;
    end short_hash;

    function get_shingles_array (
        p_input in varchar2,
        p_k     in number
    ) return typ_shingle_array is
        v_result typ_shingle_array;
    begin
        log_debug('GET_SHINGLES_ARRAY', 'BEGIN');
        select
            shingle,
            pos
        bulk collect
        into v_result
        from
            (
                select
                    shingle,
                    pos
                from
                    (
                        select
                            trim(substr(p_input, level, p_k)) shingle,
                            level                             as pos
                        from
                            dual
                        connect by nocycle
                            level <= length(p_input)
                    )
                group by
                    shingle,
                    pos
                order by
                    pos
            );

        return v_result;
        log_debug('GET_SHINGLES_ARRAY', 'END');
    exception
        when others then
         -- Log Error
            log_error('GET_SHINGLES_ARRAY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_shingles_array;

    function simhash (
        p_term in varchar2,
        p_k    in number
    ) return number
        deterministic
    is

        type array_t is
            varray(32) of number;
        v_simhash_array array_t := array_t();
        v_shingles      typ_shingle_array;
        v_shingle       varchar2(200 char);
        v_result        number := 0;
    begin
      -- Initialize SimHash and Result arrays
        for v_count in 1..32 loop
            v_simhash_array.extend;
            v_simhash_array(v_count) := 0;
        end loop;

        v_shingles := get_shingles_array(p_term, p_k);

      -- Process Shingles
        for c_shg in (
            select
                s.shingle,
                s.pos,
                ora_hash(s.shingle) shingle_hash
            from
                table ( v_shingles ) s
            order by
                pos
        ) loop
            v_shingle := c_shg.shingle_hash;
         --dbms_output.put_line('Hashing term "' || p_Term || '", Processing Shingle=' || c_shg.SHINGLE || ', Pos=' || to_char(c_shg.POS) || ', Shingle Hash=' || to_char(c_shg.SHINGLE_HASH));
            for v_count in 1..32 loop
                if halo_db_util.getbit(
                    p_number   => v_shingle,
                    p_position => v_count
                ) = 1 then
                    v_simhash_array(v_count) := v_simhash_array(v_count) + 1;
                else
                    v_simhash_array(v_count) := v_simhash_array(v_count) - 1;
                end if;
            end loop;

        end loop;
      
      -- Get SimHash
        for v_count in 1..32 loop
            if v_simhash_array(v_count) > 0 then
            --v_result := HALO_DB_UTIL.SETBIT(v_result, v_count);
            --v_result := HALO_DB_UTIL.SETBIT(v_result, 33-v_count);
                v_result := v_result + power(2, v_count - 1);
            end if;
        end loop;
      
      --dbms_output.put_line('Hash of "' || p_Term || '" is, Result=' || to_char(v_result) || ', in Binary: ' || HALO_DB_UTIL.TO_BINARY_STRING(v_result));

        return v_result;
    end simhash;

    function hash_similarity (
        p_val1 in number,
        p_val2 in number
    ) return number
        deterministic
    is
    begin
        return length(replace(
            halo_db_util.to_binary_string(halo_db_util.bitxor(p_val1, p_val2)),
            '0',
            ''
        ));
    end hash_similarity;

   -- *************************************************** ENCRYPTION FUNCTIONS ***************************************************

--   FUNCTION ENCRYPT_DES_OLD (p_In_Str IN VARCHAR2, p_Key IN VARCHAR2) RETURN RAW IS
--      v_Key       VARCHAR2(4000 CHAR);
--      v_Raw_Key   RAW(32767);
--      v_Input     VARCHAR2(32767);
--      v_Result    RAW(32767);
--   BEGIN
--      -- Both the Input string, and the Key need to be multiples of 8 characters long!
--      v_Input := HALO_DB_UTIL.PAD_STR_TO_MULTIPLE (p_In_Str => p_In_Str, p_Multiple => 8, p_PadChar => '¬');
--      v_Key := HALO_DB_UTIL.PAD_STR_TO_MULTIPLE (p_In_Str => p_Key, p_Multiple => 8, p_PadChar => '¬');
--      v_Raw_Key := UTL_RAW.cast_to_raw (v_Key);
--      DBMS_OBFUSCATION_TOOLKIT.DESENCRYPT
--      (
--         INPUT          => UTL_RAW.CAST_TO_RAW (v_Input),
--         KEY            => v_Raw_Key,
--         ENCRYPTED_DATA => v_Result
--      );
--      RETURN v_Result;
--   END ENCRYPT_DES_OLD;
--
--   FUNCTION DECRYPT_DES_OLD (p_In_RAW IN RAW, p_Key IN VARCHAR2) RETURN VARCHAR2 IS
--      v_Result  VARCHAR2(32767);
--   BEGIN
--      DBMS_OBFUSCATION_TOOLKIT.DESDECRYPT
--      (
--         INPUT => p_In_RAW,
--         KEY   => p_Key,
--         DECRYPTED_DATA => v_Result
--      );
--      v_Result := UTL_RAW.CAST_TO_VARCHAR2 (v_Result);
--      v_Result := RTRIM(v_Result, '¬');  -- Remove padding applied during encryption
--      RETURN v_Result;
--   END DECRYPT_DES_OLD;

    function encrypt_str (
        p_in_str in varchar2,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return raw is
        v_input_raw  raw(32767);
        v_key_raw    raw(32767);
        v_result_raw raw(32767);
    begin
        v_input_raw := utl_raw.cast_to_raw(p_in_str);
        v_key_raw := utl_raw.cast_to_raw(p_key);
        v_result_raw := dbms_crypto.encrypt(
            src => v_input_raw,
            typ => p_algo,
            key => v_key_raw,
            iv  => null
        );

        return v_result_raw;
    end encrypt_str;

    function decrypt_str (
        p_in_raw in raw,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return varchar2 is
        v_key_raw    raw(32767);
        v_result_raw raw(32767);
        v_result     varchar2(32767);
    begin
        v_key_raw := utl_raw.cast_to_raw(p_key);
        v_result_raw := dbms_crypto.decrypt(
            src => p_in_raw,
            typ => p_algo,
            key => v_key_raw,
            iv  => null
        );

        v_result := utl_raw.cast_to_varchar2(v_result_raw);
        return v_result;
    end decrypt_str;

   -- -- Convenience Constants for Block Ciphers
   -- DES_CBC_PKCS5  = ENCRYPT_DES + CHAIN_CBC + PAD_PKCS5;
   -- DES3_CBC_PKCS5 = ENCRYPT_3DES + CHAIN_CBC + PAD_PKCS5;
   -- AES_CBC_PKCS5  = ENCRYPT_AES + CHAIN_CBC + PAD_PKCS5;

   -- Wrapper
    function encrypt_str_des_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.des_cbc_pkcs5
        );
    end encrypt_str_des_cbc_pkcs5;

   -- Wrapper
    function decrypt_str_des_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.des_cbc_pkcs5
        );
    end decrypt_str_des_cbc_pkcs5;

   -- Wrapper
    function encrypt_str_des3_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.des3_cbc_pkcs5
        );
    end encrypt_str_des3_cbc_pkcs5;

   -- Wrapper
    function decrypt_str_des3_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.des3_cbc_pkcs5
        );
    end decrypt_str_des3_cbc_pkcs5;

   -- Wrapper
    function encrypt_str_aes_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.aes_cbc_pkcs5
        );
    end encrypt_str_aes_cbc_pkcs5;

   -- Wrapper
    function decrypt_str_aes_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.aes_cbc_pkcs5
        );
    end decrypt_str_aes_cbc_pkcs5;

   -- -- Block Cipher Algorithms
   -- ENCRYPT_DES       
   -- ENCRYPT_3DES_2KEY 
   -- ENCRYPT_3DES      
   -- ENCRYPT_AES       
   -- ENCRYPT_PBE_MD5DES
   -- ENCRYPT_AES128    
   -- ENCRYPT_AES192    
   -- ENCRYPT_AES256   

   -- Wrapper
    function encrypt_str_des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_des
        );
    end encrypt_str_des;

   -- Wrapper
    function decrypt_str_des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_des
        );
    end decrypt_str_des;

   -- Wrapper
    function encrypt_str_encrypt_3des_2key (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_3des_2key
        );
    end encrypt_str_encrypt_3des_2key;

   -- Wrapper
    function decrypt_str_encrypt_3des_2key (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_3des_2key
        );
    end decrypt_str_encrypt_3des_2key;

   -- Wrapper
    function encrypt_str_3des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_3des
        );
    end encrypt_str_3des;

   -- Wrapper
    function decrypt_str_3des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_3des
        );
    end decrypt_str_3des;

   -- Wrapper
    function encrypt_str_aes (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes
        );
    end encrypt_str_aes;

   -- Wrapper
    function decrypt_str_aes (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes
        );
    end decrypt_str_aes;

   -- Wrapper
    function encrypt_str_encrypt_pbe_md5des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_pbe_md5des
        );
    end encrypt_str_encrypt_pbe_md5des;

   -- Wrapper
    function decrypt_str_encrypt_pbe_md5des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_pbe_md5des
        );
    end decrypt_str_encrypt_pbe_md5des;

   -- Wrapper
    function encrypt_str_aes128 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes128
        );
    end encrypt_str_aes128;

   -- Wrapper
    function decrypt_str_aes128 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes128
        );
    end decrypt_str_aes128;

   -- Wrapper
    function encrypt_str_aes192 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes192
        );
    end encrypt_str_aes192;

   -- Wrapper
    function decrypt_str_aes192 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes192
        );
    end decrypt_str_aes192;

   -- Wrapper
    function encrypt_str_aes256 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw is
    begin
        return encrypt_str(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes256
        );
    end encrypt_str_aes256;

   -- Wrapper
    function decrypt_str_aes256 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2 is
    begin
        return decrypt_str(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.encrypt_aes256
        );
    end decrypt_str_aes256;

   -- -- MAC Functions
   -- HMAC_MD5           CONSTANT PLS_INTEGER            :=     1;
   -- HMAC_SH1           CONSTANT PLS_INTEGER            :=     2;
   -- HMAC_SH256         CONSTANT PLS_INTEGER            :=     3;
   -- HMAC_SH384         CONSTANT PLS_INTEGER            :=     4;
   -- HMAC_SH512         CONSTANT PLS_INTEGER            :=     5;

    function encrypt_str_hmac (
        p_in_str in varchar2,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return raw is
        v_input_raw  raw(32767);
        v_key_raw    raw(32767);
        v_result_raw raw(32767);
    begin
      --v_Input_RAW := UTL_RAW.cast_to_raw(p_In_Str);
        v_input_raw := str_to_raw(p_in_str);
      --v_Key_RAW := UTL_RAW.cast_to_raw(p_Key);
        v_key_raw := str_to_raw(p_key);
        v_result_raw := dbms_crypto.mac(
            src => v_input_raw,
            typ => p_algo,
            key => v_key_raw
        );

        return v_result_raw;
    end encrypt_str_hmac;

    function decrypt_str_hmac (
        p_in_raw in raw,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return varchar2 is
        v_key_raw    raw(32767);
        v_result_raw raw(32767);
        v_result     varchar2(32767);
    begin
      --v_Key_RAW := UTL_RAW.cast_to_raw(p_Key);
        v_key_raw := str_to_raw(p_key);
        v_result_raw := dbms_crypto.mac(
            src => p_in_raw,
            typ => p_algo,
            key => v_key_raw
        );
      --v_Result := UTL_RAW.cast_to_varchar2 (v_Result_RAW);
        v_result := raw_to_str(v_result_raw);
        return v_result;
    end decrypt_str_hmac;

   -- Wrapper
    function encrypt_str_hmac_md5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic
    is
    begin
        return encrypt_str_hmac(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_md5
        );
    end encrypt_str_hmac_md5;

   -- Wrapper
    function decrypt_str_hmac_md5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return decrypt_str_hmac(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_md5
        );
    end decrypt_str_hmac_md5;

   -- Wrapper
    function encrypt_str_hmac_sh1 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic
    is
    begin
        return encrypt_str_hmac(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh1
        );
    end encrypt_str_hmac_sh1;

   -- Wrapper
    function decrypt_str_hmac_sh1 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return decrypt_str_hmac(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh1
        );
    end decrypt_str_hmac_sh1;

   -- Wrapper
    function encrypt_str_hmac_sh256 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic
    is
    begin
        return encrypt_str_hmac(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh256
        );
    end encrypt_str_hmac_sh256;

   -- Wrapper
    function decrypt_str_hmac_sh256 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return decrypt_str_hmac(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh256
        );
    end decrypt_str_hmac_sh256;

   -- Wrapper
    function encrypt_str_hmac_sh384 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic
    is
    begin
        return encrypt_str_hmac(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh384
        );
    end encrypt_str_hmac_sh384;

   -- Wrapper
    function decrypt_str_hmac_sh384 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return decrypt_str_hmac(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh384
        );
    end decrypt_str_hmac_sh384;

   -- Wrapper
    function encrypt_str_hmac_sh512 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic
    is
    begin
        return encrypt_str_hmac(
            p_in_str => p_in_str,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh512
        );
    end encrypt_str_hmac_sh512;

   -- Wrapper
    function decrypt_str_hmac_sh512 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return decrypt_str_hmac(
            p_in_raw => p_in_raw,
            p_key    => p_key,
            p_algo   => dbms_crypto.hmac_sh512
        );
    end decrypt_str_hmac_sh512;

    procedure do_all is
    begin
      --MAKE_SHINGLES;
        null;
    end do_all;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        job_schedule;
        start_scheduled_job;
    end do_all_background;

end hash_util;
/

