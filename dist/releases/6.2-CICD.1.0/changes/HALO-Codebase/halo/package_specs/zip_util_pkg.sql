-- liquibase formatted sql
-- changeset HALO:1764246452221 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\zip_util_pkg.sql
-- sqlcl_snapshot src/database/halo/package_specs/zip_util_pkg.sql:null:7e70b3288442e5a462736051e9fd553bb6c4bd3c:create

create or replace package halo.zip_util_pkg authid current_user as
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
* MK      16.04.2014  Removed UTL_FILE dependencies and file operations
* MK      01.07.2014  Added get_file_clob to immediately retrieve file content as a CLOB
*
* @headcom
**/
  /** List of all files within zipped file */
    type t_file_list is
        table of clob;
    function little_endian (
        p_big   in number,
        p_bytes in pls_integer := 4
    ) return raw;

    function get_file_list (
        p_zipped_blob in blob,
        p_encoding    in varchar2 := null /* Use CP850 for zip files created with a German Winzip to see umlauts, etc */
    ) return t_file_list;

    function get_file (
        p_zipped_blob in blob,
        p_file_name   in varchar2,
        p_encoding    in varchar2 := null
    ) return blob;

    function get_file_clob (
        p_zipped_blob in blob,
        p_file_name   in varchar2,
        p_encoding    in varchar2 := null
    ) return clob;

    procedure add_file (
        p_zipped_blob in out nocopy blob,
        p_name        in varchar2,
        p_content     in blob
    );

    procedure add_file (
        p_zipped_blob in out nocopy blob,
        p_name        in varchar2,
        p_content     clob
    );

    procedure finish_zip (
        p_zipped_blob in out nocopy blob
    );

end zip_util_pkg;
/

