-- liquibase formatted sql
-- changeset HALO:1764246438075 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\zip_util_pkg.sql
-- sqlcl_snapshot src/database/halo/package_bodies/zip_util_pkg.sql:null:d1b02cfb0afd1555837c6a213718e67cdae3a9f7:create

create or replace package body halo.zip_util_pkg is
/**
* Purpose:      Package handles zipping and unzipping of files
*
* Remarks:      by Anton Scheffer, see http://forums.oracle.com/forums/thread.jspa?messageID=9289744#9289744
* 
*               for unzipping, see http://technology.amis.nl/blog/8090/parsing-a-microsoft-word-docx-and-unzip-zipfiles-with-plsql
*               for zipping, see http://forums.oracle.com/forums/thread.jspa?threadID=1115748&tstart=0
*
* Who     Date        Description
* ------  ----------  --------------------------------
* MBR     09.01.2011  Created
* MBR     21.05.2012  Fixed a bug related to use of dbms_lob.substr in get_file (use dbms_lob.copy instead)
* MK      01.07.2014  Added get_file_clob to immediatly retrieve file content as a CLOB
*
* @headcom
*/
  /* Constants */
    c_max_length   constant pls_integer := 32767;
    c_file_comment constant raw(32767) := utl_raw.cast_to_raw('Implementation by Anton Scheffer');
  /**
  * Convert to little endian raw
  */
    function little_endian (
        p_big   in number,
        p_bytes in pls_integer := 4
    ) return raw as
    begin
        return utl_raw.substr(
            utl_raw.cast_from_binary_integer(p_big, utl_raw.little_endian),
            1,
            p_bytes
        );
    end little_endian;

    function get_modify_date (
        p_modify_date in date default sysdate
    ) return raw as
    begin
        return little_endian(to_number(to_char(p_modify_date, 'dd')) + to_number(to_char(p_modify_date, 'mm')) * 32 +(to_number(to_char
        (p_modify_date, 'yyyy')) - 1980) * 512,
                             2);
    end get_modify_date;

    function get_modify_time (
        p_modify_date in date default sysdate
    ) return raw as
    begin
        return little_endian(to_number(to_char(p_modify_date, 'ss')) / 2 + to_number(to_char(p_modify_date, 'mi')) * 32 + to_number(to_char
        (p_modify_date, 'hh24')) * 2048,
                             2);
    end get_modify_time;

    function raw2num (
        p_value in raw
    ) return number as
    begin                                               -- note: FFFFFFFF => -1
        return utl_raw.cast_to_binary_integer(p_value, utl_raw.little_endian);
    end raw2num;

    function raw2varchar2 (
        p_raw      in raw,
        p_encoding in varchar2
    ) return varchar2 as
    begin
        return nvl(
            utl_i18n.raw_to_char(p_raw, p_encoding),
            utl_i18n.raw_to_char(p_raw,
                                 utl_i18n.map_charset(p_encoding, utl_i18n.generic_context, utl_i18n.iana_to_oracle))
        );
    end raw2varchar2;

    function raw2varchar2 (
        p_zipped_blob in blob,
        p_start_index in number,
        p_end_index   in number,
        p_encoding    in varchar2
    ) return varchar2 as
    begin
        return raw2varchar2(
            dbms_lob.substr(p_zipped_blob, p_start_index, p_end_index),
            p_encoding
        );
    end raw2varchar2;

    function raw2num (
        p_zipped_blob in blob,
        p_start_index in number,
        p_end_index   in number
    ) return number as
    begin
        return raw2num(dbms_lob.substr(p_zipped_blob, p_start_index, p_end_index));
    end raw2num;

    function get_file_list (
        p_zipped_blob in blob,
        p_encoding    in varchar2 := null
    ) return t_file_list as
        l_index        integer;
        l_header_index integer;
        l_file_list    t_file_list;
    begin
        l_index := dbms_lob.getlength(p_zipped_blob) - 21;
        loop
            exit when dbms_lob.substr(p_zipped_blob, 4, l_index) = hextoraw('504B0506')
            or l_index < 1;

            l_index := l_index - 1;
        end loop;

        if l_index <= 0 then
            return null;
        end if;
        l_header_index := raw2num(p_zipped_blob, 4, l_index + 16) + 1;
        l_file_list := t_file_list();
        l_file_list.extend(raw2num(p_zipped_blob, 2, l_index + 10));
        for i in 1..raw2num(p_zipped_blob, 2, l_index + 8) loop
            l_file_list(i) := raw2varchar2(p_zipped_blob,
                                           raw2num(p_zipped_blob, 2, l_header_index + 28),
                                           l_header_index + 46,
                                           p_encoding);

            l_header_index := l_header_index + 46 + raw2num(dbms_lob.substr(p_zipped_blob, 2, l_header_index + 28)) + raw2num(dbms_lob.substr
            (p_zipped_blob, 2, l_header_index + 30)) + raw2num(dbms_lob.substr(p_zipped_blob, 2, l_header_index + 32));

        end loop;

        return l_file_list;
    end get_file_list;

    function get_file (
        p_zipped_blob in blob,
        p_file_name   in varchar2,
        p_encoding    in varchar2 := null
    ) return blob as
        l_retval       blob;
        l_index        integer;
        l_header_index integer;
        l_file_index   integer;
    begin
        l_index := dbms_lob.getlength(p_zipped_blob) - 21;
        loop
            exit when dbms_lob.substr(p_zipped_blob, 4, l_index) = hextoraw('504B0506')
            or l_index < 1;

            l_index := l_index - 1;
        end loop;

        if l_index <= 0 then
            return null;
        end if;
        l_header_index := raw2num(p_zipped_blob, 4, l_index + 16) + 1;
        for i in 1..raw2num(p_zipped_blob, 2, l_index + 8) loop
            if p_file_name = raw2varchar2(p_zipped_blob,
                                          raw2num(p_zipped_blob, 2, l_header_index + 28),
                                          l_header_index + 46,
                                          p_encoding) then
                if dbms_lob.substr(p_zipped_blob, 2, l_header_index + 10) = hextoraw('0800') -- deflate
                 then
                    l_file_index := raw2num(p_zipped_blob, 4, l_header_index + 42);
                    l_retval := hextoraw('1F8B0800000000000003'); -- gzip header
                    dbms_lob.copy(l_retval,
                                  p_zipped_blob,
                                  raw2num(p_zipped_blob, 4, l_file_index + 19),
                                  11,
                                  l_file_index + 31 + raw2num(p_zipped_blob, 2, l_file_index + 27) + raw2num(p_zipped_blob, 2, l_file_index
                                  + 29));

                    dbms_lob.append(l_retval,
                                    dbms_lob.substr(p_zipped_blob, 4, l_file_index + 15));

                    dbms_lob.append(l_retval,
                                    dbms_lob.substr(p_zipped_blob, 4, l_file_index + 23));

                    return utl_compress.lz_uncompress(l_retval);
                end if;

                if dbms_lob.substr(p_zipped_blob, 2, l_header_index + 10) = hextoraw('0000') -- The file is stored (no compression)

                 then
                    l_file_index := raw2num(p_zipped_blob, 4, l_header_index + 42);
                    dbms_lob.createtemporary(l_retval,
                                             cache => true);
                    dbms_lob.copy(
                        dest_lob    => l_retval,
                        src_lob     => p_zipped_blob,
                        amount      => raw2num(p_zipped_blob, 4, l_file_index + 19),
                        dest_offset => 1,
                        src_offset  => l_file_index + 31 + raw2num(dbms_lob.substr(p_zipped_blob, 2, l_file_index + 27)) + raw2num(dbms_lob.substr
                        (p_zipped_blob, 2, l_file_index + 29))
                    );

                    return l_retval;
                end if;

            end if;

            l_header_index := l_header_index + 46 + raw2num(p_zipped_blob, 2, l_header_index + 28) + raw2num(p_zipped_blob, 2, l_header_index
            + 30) + raw2num(p_zipped_blob, 2, l_header_index + 32);

        end loop;

        return null;
    end get_file;

    function get_file_clob (
        p_zipped_blob in blob,
        p_file_name   in varchar2,
        p_encoding    in varchar2 := null
    ) return clob as

        l_file_blob   blob;
        l_return      clob;
        l_dest_offset integer := 1;
        l_src_offset  integer := 1;
        l_warning     integer;
        l_lang_ctx    integer := dbms_lob.default_lang_ctx;
    begin
        l_file_blob := get_file(
            p_zipped_blob => p_zipped_blob,
            p_file_name   => p_file_name,
            p_encoding    => p_encoding
        );

        if l_file_blob is null then
            raise_application_error(-20000, 'File not found...');
        end if;
        dbms_lob.createtemporary(l_return, true);
        dbms_lob.converttoclob(
            dest_lob     => l_return,
            src_blob     => l_file_blob,
            amount       => dbms_lob.lobmaxsize,
            dest_offset  => l_dest_offset,
            src_offset   => l_src_offset,
            blob_csid    => dbms_lob.default_csid,
            lang_context => l_lang_ctx,
            warning      => l_warning
        );

        return l_return;
    end get_file_clob;

    procedure add_file (
        p_zipped_blob in out nocopy blob,
        p_name        in varchar2,
        p_content     in blob
    ) as
        l_new_file       blob;
        l_content_length integer;
    begin
        l_new_file := utl_compress.lz_compress(p_content);
        l_content_length := dbms_lob.getlength(l_new_file);
        if p_zipped_blob is null then
            dbms_lob.createtemporary(p_zipped_blob, true);
        end if;
        dbms_lob.append(p_zipped_blob,
                        utl_raw.concat(
                   hextoraw('504B0304')                                -- Local file header signature
                   ,
                   hextoraw('1400')                                    -- version 2.0
                   ,
                   hextoraw('0000')                                    -- no General purpose bits
                   ,
                   hextoraw('0800')                                    -- deflate
                   ,
                   get_modify_time                                       -- File last modification time
                   ,
                   get_modify_date                                       -- File last modification date
                   ,
                   dbms_lob.substr(l_new_file, 4, l_content_length - 7) -- CRC-321
                   ,
                   little_endian(l_content_length - 18)                -- compressed size
                   ,
                   little_endian(dbms_lob.getlength(p_content))      -- uncompressed size
                   ,
                   little_endian(
                       length(p_name),
                       2
                   )                  -- File name length
                   ,
                   hextoraw('0000')                                    -- Extra field length
                   ,
                   utl_raw.cast_to_raw(p_name)                         -- File name
               ));

        dbms_lob.copy(p_zipped_blob,
                      l_new_file,
                      l_content_length - 18,
                      dbms_lob.getlength(p_zipped_blob) + 1,
                      11);  -- compressed content
        dbms_lob.freetemporary(l_new_file);
    end add_file;

    procedure add_file (
        p_zipped_blob in out nocopy blob,
        p_name        in varchar2,
        p_content     clob
    ) as

        l_tmp       blob;
        dest_offset integer := 1;
        src_offset  integer := 1;
        l_warning   integer;
        l_lang_ctx  integer := dbms_lob.default_lang_ctx;
    begin
        dbms_lob.createtemporary(l_tmp, true);
        dbms_lob.converttoblob(l_tmp,
                               p_content,
                               dbms_lob.lobmaxsize,
                               dest_offset,
                               src_offset,
                               nls_charset_id('AL32UTF8'),
                               l_lang_ctx,
                               l_warning);

        add_file(p_zipped_blob, p_name, l_tmp);
        dbms_lob.freetemporary(l_tmp);
    end add_file;

    procedure finish_zip (
        p_zipped_blob in out nocopy blob
    ) as
        l_cnt              pls_integer := 0;
        l_offset           integer;
        l_offset_directory integer;
        l_offset_header    integer;
    begin
        l_offset_directory := dbms_lob.getlength(p_zipped_blob);
        l_offset := dbms_lob.instr(p_zipped_blob,
                                   hextoraw('504B0304'),
                                   1);
        while l_offset > 0 loop
            l_cnt := l_cnt + 1;
            dbms_lob.append(p_zipped_blob,
                            utl_raw.concat(
                       hextoraw('504B0102')                           -- Central directory file header signature
                       ,
                       hextoraw('1400')                               -- version 2.0
                       ,
                       dbms_lob.substr(p_zipped_blob, 26, l_offset + 4),
                       hextoraw('0000')                               -- File comment length
                       ,
                       hextoraw('0000')                               -- Disk number where file starts
                       ,
                       hextoraw('0100')                               -- Internal file attributes
                       ,
                       hextoraw('2000B681')                           -- External file attributes
                       ,
                       little_endian(l_offset - 1)                    -- Relative offset of local file header
                       ,
                       dbms_lob.substr(p_zipped_blob,
                                       utl_raw.cast_to_binary_integer(
                           dbms_lob.substr(p_zipped_blob, 2, l_offset + 26),
                           utl_raw.little_endian
                       ),
                                       l_offset + 30)                                 -- File name
                   ));

            l_offset := dbms_lob.instr(p_zipped_blob,
                                       hextoraw('504B0304'),
                                       l_offset + 32);

        end loop;

        l_offset_header := dbms_lob.getlength(p_zipped_blob);
        dbms_lob.append(p_zipped_blob,
                        utl_raw.concat(
                   hextoraw('504B0506')                                         -- End of central directory signature
                   ,
                   hextoraw('0000')                                            -- Number of this disk
                   ,
                   hextoraw('0000')                                            -- Disk where central directory starts
                   ,
                   little_endian(l_cnt, 2)                                     -- Number of central directory records on this disk
                   ,
                   little_endian(l_cnt, 2)                                     -- Total number of central directory records
                   ,
                   little_endian(l_offset_header - l_offset_directory)         -- Size of central directory
                   ,
                   little_endian(l_offset_directory)                           -- Relative offset of local file header
                   ,
                   little_endian(
                       nvl(
                           utl_raw.length(c_file_comment),
                           0
                       ),
                       2
                   ) -- ZIP file comment length
                   ,
                   c_file_comment
               ));

    end finish_zip;

end zip_util_pkg;
/

