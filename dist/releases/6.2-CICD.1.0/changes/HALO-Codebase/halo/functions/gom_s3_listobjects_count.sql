-- liquibase formatted sql
-- changeset HALO:1764246098452 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_listobjects_count.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_listobjects_count.sql:null:cbeef86921e8ba77b4db46aa1eebde8f51dff667:create

create or replace function halo.gom_s3_listobjects_count (
    p_folder varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Counts the number of records in an S3 folder 
-- Input/Output:       p_folder: The folder for which an object count should be provided. Must be a valid S3 object folder path ending with "/" 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 2020-04-17 PSP, Updated to return number instead of CLOB (HALO 2.2 - improvement with no functional impact)
--                     3.0, 2023-09-13 Stjepan Belcic, Updated to escape the special characters in folder name.
------------------------------------------------ 
    v_keycount varchar2(255);
    ref_doc    xmltype;
    v_folder   varchar2(4000);
begin
    v_folder := replace(p_folder, ' ', '%20');
    v_folder := replace(v_folder, '/', '%2F');
    v_folder := replace(v_folder, '&', '%26');
    ref_doc := sys.xmltype.createxml(gom_s3_listobjects(v_folder));
    select
        xt."KeyCount"
    into v_keycount
    from
        xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
        '/'
                passing ref_doc
            columns
                "KeyCount" varchar2(6) path '/ListBucketResult/KeyCount'
        ) xt;

    return v_keycount;
end;
/

