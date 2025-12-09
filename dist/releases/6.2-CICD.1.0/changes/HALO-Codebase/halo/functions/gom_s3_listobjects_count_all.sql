-- liquibase formatted sql
-- changeset HALO:1764246098514 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_listobjects_count_all.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_listobjects_count_all.sql:null:c0b748fe8277c86c73913bbeb1b102547ab1babb:create

create or replace function halo.gom_s3_listobjects_count_all (
    p_master_id number
) return number is 
------------------------------------------------ 
-- Purpose:            Counts the number of s3 attachments in a master record
-- Input/Output:       p_master_id: The ID of the master record
-- Version:            1.0, 2021-03-02 PSP, Created
------------------------------------------------ 
    v_keycount number;
begin
    select
        count(1)
    into v_keycount
    from
        gom_process_master,
        xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
        'ListBucketResult/Contents'
                passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                )
                                                                   || '/'
                                                                   || get_unique_key(master_id, revision) || '/')) )
            columns
                "Key" varchar2(4000) path 'Key'
        )
    where
            master_id = p_master_id
        and nvl(master_deactivated, 0) = 0;

    return v_keycount;
end;
/

