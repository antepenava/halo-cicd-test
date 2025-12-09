-- liquibase formatted sql
-- changeset HALO:1764246441691 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\hash_util.sql
-- sqlcl_snapshot src/database/halo/package_specs/hash_util.sql:null:a22c84b3b343b688a1a89da3705763fe5c000509:create

create or replace package halo.hash_util is
/******************************************************************************
   NAME:       HASH_UTIL
   PURPOSE:    Hash functions
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.3        2023/10/11  lomaxd     Added full suite of Cryptographic functions.
   1.2        2023/10/11  lomaxd     Added BASE64_ENCODE + BASE64_DECODE.
   1.1        2023/05/25  lomaxd     Moved hash functions from HALO_DB_UTIL into here.
   1.0        2023/04/15  lomaxd     Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'DB';
    k_package_name constant varchar2(50 char) := 'HASH_UTIL';

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_HASH_UTIL';
    k_job_str constant varchar2(2000 char) := 'HASH_UTIL.DO_ALL;';
    type typ_shingle is record (
            shingle varchar2(100 char),
            pos     number
    );
    type typ_shingle_array is
        table of typ_shingle index by pls_integer;

   -- Helpers
    function guid return varchar2;

    function str_to_raw (
        p_in in varchar2
    ) return raw
        deterministic;

    function raw_to_str (
        p_in in raw
    ) return varchar2
        deterministic;

   -- Hash functions
    function hash_md5 (
        p_in in varchar2
    ) return raw
        deterministic;

    function hash_clob_md5 (
        p_in in clob
    ) return raw
        deterministic;

    function hash_sha1 (
        p_in in varchar2
    ) return raw
        deterministic;

    function hash_sha256 (
        p_in in varchar2
    ) return raw
        deterministic;

    function hash_sha384 (
        p_in in varchar2
    ) return raw
        deterministic;

    function hash_sha512 (
        p_in in varchar2
    ) return raw
        deterministic;

    function base64 (
        p_in in raw
    ) return varchar2
        deterministic;

    function base64_encode (
        p_in_blob in blob
    ) return clob
        deterministic;

    function base64_decode (
        p_in_clob clob
    ) return blob
        deterministic;

    function short_hash (
        p_in in varchar2
    ) return varchar2
        deterministic;

    function short_hash_byte (
        p_in in varchar2
    ) return varchar2
        deterministic;

    function get_shingles_array (
        p_input in varchar2,
        p_k     in number
    ) return typ_shingle_array;

    function simhash (
        p_term in varchar2,
        p_k    in number
    ) return number
        deterministic;

    function hash_similarity (
        p_val1 in number,
        p_val2 in number
    ) return number
        deterministic;

   -- HMAC Functions
    function encrypt_str_hmac (
        p_in_str in varchar2,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return raw;

    function decrypt_str_hmac (
        p_in_raw in raw,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return varchar2;

   -- Encryption Functions
   --FUNCTION ENCRYPT_DES_OLD (p_In_Str IN VARCHAR2, p_Key IN VARCHAR2) RETURN RAW;
   --FUNCTION DECRYPT_DES_OLD (p_In_RAW IN RAW, p_Key IN VARCHAR2) RETURN VARCHAR2;
    function encrypt_str (
        p_in_str in varchar2,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return raw;

    function decrypt_str (
        p_in_raw in raw,
        p_key    in varchar2,
        p_algo   in pls_integer
    ) return varchar2;

    function encrypt_str_des_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_des_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_des3_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_des3_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_aes_cbc_pkcs5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_aes_cbc_pkcs5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_encrypt_3des_2key (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_encrypt_3des_2key (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_3des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_3des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_aes (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_aes (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_encrypt_pbe_md5des (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_encrypt_pbe_md5des (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_aes128 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_aes128 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_aes192 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_aes192 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

    function encrypt_str_aes256 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw;

    function decrypt_str_aes256 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2;

   -- HMAC Functions
    function encrypt_str_hmac_md5 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic;

    function decrypt_str_hmac_md5 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic;

    function encrypt_str_hmac_sh1 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic;

    function decrypt_str_hmac_sh1 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic;

    function encrypt_str_hmac_sh256 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic;

    function decrypt_str_hmac_sh256 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic;

    function encrypt_str_hmac_sh384 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic;

    function decrypt_str_hmac_sh384 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic;

    function encrypt_str_hmac_sh512 (
        p_in_str in varchar2,
        p_key    in varchar2
    ) return raw
        deterministic;

    function decrypt_str_hmac_sh512 (
        p_in_raw in raw,
        p_key    in varchar2
    ) return varchar2
        deterministic;

    procedure do_all;

    procedure do_all_background;

end hash_util;
/

