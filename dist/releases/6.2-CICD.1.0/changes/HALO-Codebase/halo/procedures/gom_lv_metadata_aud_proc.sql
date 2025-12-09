-- liquibase formatted sql
-- changeset HALO:1764324939392 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_lv_metadata_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_lv_metadata_aud_proc.sql:null:3421c25c06c2743f5b5354baea7de393b6665535:create

create or replace procedure halo.gom_lv_metadata_aud_proc is  
------------------------------------------------ 
-- Purpose:            Writes pending audit records to the shared audit log for GOM_LV_METADATA 
-- Input/Output:       N/A 
-- Version:            1.0, 2019-06-10 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 08-APR-2020 (PSP) Updated with LOV columns (HALO 2.2)  
--                     3.0, 26-02-2022 (PSP) Added extra column (HALO 4.0) 
--                     4.0, 2022-08-04 PSP, Added old value support JIRA-HLP-1904  
--                     5.0, 2023-10-19 JD, Added context filter for multi-tenancy
--					   6.0, 2024-06-11 HLP-9407 Add 2 charval and 2 numval and language code
--                     7.0, 2024-11-28 HLP-10294 reset the deleting flag
------------------------------------------------  
    old_row        gom_lv_metadata_temp_audit%rowtype;
    new_row        gom_lv_metadata_temp_audit%rowtype;
    listvaluename  varchar2(500);
    deleting       number := 0;
    record_version number;
    cursor audit_recs is  
     -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record) 
    select distinct
        audit_seq
    from
        gom_lv_metadata_temp_audit
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        audit_seq asc;

begin 
    -- Loop through each unprocessed dataset (old and new values) 
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_lv_metadata_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_lv_metadata_temp_audit
            where
                    audit_seq = recs.audit_seq
                and old_new = 'NEW'; 
         -- New record found so NOT deleting
            deleting := 0;
        exception
            when no_data_found then
                deleting := 1;
        end;

        begin
            select
                listname
            into listvaluename
            from
                view_list_value_names
            where
                listid = nvl(old_row.refid, new_row.refid);

        exception
            when others then
                null;
        end;

        if deleting = 0 then -- Updating or inserting   
            record_version := gom_current_record_version(-88888) + 1;
            if nvl(old_row.refid, -1) <> nvl(new_row.refid, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - REFID', new_row.refid, -88888,
                                   record_version, old_row.refid);

            end if;

            if nvl(old_row.textcol1, -1) <> nvl(new_row.textcol1, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL1', new_row.textcol1, -88888,
                                   record_version, old_row.textcol1);
            end if;

            if nvl(old_row.showcol1, -1) <> nvl(new_row.showcol1, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL1', new_row.showcol1, -88888,
                                   record_version, old_row.showcol1);
            end if;

            if nvl(old_row.textcol2, -1) <> nvl(new_row.textcol2, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL2', new_row.textcol2, -88888,
                                   record_version, old_row.textcol2);
            end if;

            if nvl(old_row.showcol2, -1) <> nvl(new_row.showcol2, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL2', new_row.showcol2, -88888,
                                   record_version, old_row.showcol2);
            end if;

            if nvl(old_row.textcol3, -1) <> nvl(new_row.textcol3, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL3', new_row.textcol3, -88888,
                                   record_version, old_row.textcol3);
            end if;

            if nvl(old_row.showcol3, -1) <> nvl(new_row.showcol3, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL3', new_row.showcol3, -88888,
                                   record_version, old_row.showcol3);
            end if;

            if nvl(old_row.textcol4, -1) <> nvl(new_row.textcol4, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL4', new_row.textcol4, -88888,
                                   record_version, old_row.textcol4);
            end if;

            if nvl(old_row.showcol4, -1) <> nvl(new_row.showcol4, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL4', new_row.showcol4, -88888,
                                   record_version, old_row.showcol4);
            end if;

            if nvl(old_row.textcol5, -1) <> nvl(new_row.textcol5, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL5', new_row.textcol5, -88888,
                                   record_version, old_row.textcol5);
            end if;

            if nvl(old_row.showcol5, -1) <> nvl(new_row.showcol5, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL5', new_row.showcol5, -88888,
                                   record_version, old_row.showcol5);
            end if;

            if nvl(old_row.textcol6, -1) <> nvl(new_row.textcol6, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL6', new_row.textcol6, -88888,
                                   record_version, old_row.textcol6);
            end if;

            if nvl(old_row.showcol6, -1) <> nvl(new_row.showcol6, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL6', new_row.showcol6, -88888,
                                   record_version, old_row.showcol6);
            end if;

            if nvl(old_row.textcol7, -1) <> nvl(new_row.textcol7, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL7', new_row.textcol7, -88888,
                                   record_version, old_row.textcol7);
            end if;

            if nvl(old_row.showcol7, -1) <> nvl(new_row.showcol7, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL7', new_row.showcol7, -88888,
                                   record_version, old_row.showcol7);
            end if;

            if nvl(old_row.textcol8, -1) <> nvl(new_row.textcol8, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL8', new_row.textcol8, -88888,
                                   record_version, old_row.textcol8);
            end if;

            if nvl(old_row.showcol8, -1) <> nvl(new_row.showcol8, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL8', new_row.showcol8, -88888,
                                   record_version, old_row.showcol8);
            end if;

            if nvl(old_row.textcol9, -1) <> nvl(new_row.textcol9, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL9', new_row.textcol9, -88888,
                                   record_version, old_row.textcol9);
            end if;

            if nvl(old_row.showcol9, -1) <> nvl(new_row.showcol9, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL9', new_row.showcol9, -88888,
                                   record_version, old_row.showcol9);
            end if;

            if nvl(old_row.textcol10, -1) <> nvl(new_row.textcol10, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL10', new_row.textcol10, -88888,
                                   record_version, old_row.textcol10);
            end if;

            if nvl(old_row.showcol10, -1) <> nvl(new_row.showcol10, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL11', new_row.showcol10, -88888,
                                   record_version, old_row.showcol10);
            end if;

            if nvl(old_row.textcol11, -1) <> nvl(new_row.textcol11, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL11', new_row.textcol11, -88888,
                                   record_version, old_row.textcol11);
            end if;

            if nvl(old_row.showcol11, -1) <> nvl(new_row.showcol11, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL11', new_row.showcol11, -88888,
                                   record_version, old_row.showcol11);
            end if;

            if nvl(old_row.textcol12, -1) <> nvl(new_row.textcol12, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL12', new_row.textcol12, -88888,
                                   record_version, old_row.textcol12);
            end if;

            if nvl(old_row.showcol12, -1) <> nvl(new_row.showcol12, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL12', new_row.showcol12, -88888,
                                   record_version, old_row.showcol12);
            end if;

            if nvl(old_row.textcol13, -1) <> nvl(new_row.textcol13, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL13', new_row.textcol13, -88888,
                                   record_version, old_row.textcol13);
            end if;

            if nvl(old_row.showcol13, -1) <> nvl(new_row.showcol13, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL13', new_row.showcol13, -88888,
                                   record_version, old_row.showcol13);
            end if;

            if nvl(old_row.limit_to_process, -1) <> nvl(new_row.limit_to_process, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - LIMIT_TO_PROCESS', new_row.limit_to_process, -88888
                                                                                ,
                                   record_version, old_row.limit_to_process);
            end if;

            if nvl(old_row.limit_to_group, -1) <> nvl(new_row.limit_to_group, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'List Value Metadata['
                                                                                || listvaluename
                                                                                || ']: '
                                                                                || new_row.refid
                                                                                || ' - LIMIT_TO_GROUP', new_row.limit_to_group, -88888
                                                                                ,
                                   record_version, old_row.limit_to_group);
            end if;

            if nvl(old_row.textcol14, -1) <> nvl(new_row.textcol14, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL14', new_row.textcol14, -88888,
                                   record_version, old_row.textcol14);
            end if;

            if nvl(old_row.textcol15, -1) <> nvl(new_row.textcol15, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL15', new_row.textcol15, -88888,
                                   record_version, old_row.textcol15);
            end if;

            if nvl(old_row.showcol15, -1) <> nvl(new_row.showcol15, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL15', new_row.showcol15, -88888,
                                   record_version, old_row.showcol15);
            end if;

            if nvl(old_row.textcol16, -1) <> nvl(new_row.textcol16, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL16', new_row.textcol16, -88888,
                                   record_version, old_row.textcol16);
            end if;

            if nvl(old_row.showcol16, -1) <> nvl(new_row.showcol16, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL16', new_row.showcol16, -88888,
                                   record_version, old_row.showcol16);
            end if;

            if nvl(old_row.showcol17, -1) <> nvl(new_row.showcol17, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL17', new_row.showcol17, -88888,
                                   record_version, old_row.showcol17);
            end if;

            if nvl(old_row.showcol18, -1) <> nvl(new_row.showcol18, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL18', new_row.showcol18, -88888,
                                   record_version, old_row.showcol18);
            end if;

            if nvl(old_row.showcol19, -1) <> nvl(new_row.showcol19, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL19', new_row.showcol19, -88888,
                                   record_version, old_row.showcol19);
            end if;

            if nvl(old_row.showcol20, -1) <> nvl(new_row.showcol20, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL20', new_row.showcol20, -88888,
                                   record_version, old_row.showcol20);
            end if;

            if nvl(old_row.showcol21, -1) <> nvl(new_row.showcol21, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - SHOWCOL21', new_row.showcol21, -88888,
                                   record_version, old_row.showcol21);
            end if;

            if nvl(old_row.textcol17, -1) <> nvl(new_row.textcol17, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL17', new_row.textcol17, -88888,
                                   record_version, old_row.textcol17);
            end if;

            if nvl(old_row.textcol18, -1) <> nvl(new_row.textcol18, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL18', new_row.textcol18, -88888,
                                   record_version, old_row.textcol18);
            end if;

            if nvl(old_row.textcol19, -1) <> nvl(new_row.textcol19, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL19', new_row.textcol19, -88888,
                                   record_version, old_row.textcol19);
            end if;

            if nvl(old_row.textcol20, -1) <> nvl(new_row.textcol20, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL20', new_row.textcol20, -88888,
                                   record_version, old_row.textcol20);
            end if;

            if nvl(old_row.textcol21, -1) <> nvl(new_row.textcol21, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - TEXTCOL21', new_row.textcol21, -88888,
                                   record_version, old_row.textcol21);
            end if;

            if nvl(old_row.lovcol1, -1) <> nvl(new_row.lovcol1, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL1', new_row.lovcol1, -88888,
                                   record_version, old_row.lovcol1);
            end if;

            if nvl(old_row.lovcol2, -1) <> nvl(new_row.lovcol2, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL2', new_row.lovcol2, -88888,
                                   record_version, old_row.lovcol2);
            end if;

            if nvl(old_row.lovcol3, -1) <> nvl(new_row.lovcol3, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL3', new_row.lovcol3, -88888,
                                   record_version, old_row.lovcol3);
            end if;

            if nvl(old_row.lovcol4, -1) <> nvl(new_row.lovcol4, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL4', new_row.lovcol4, -88888,
                                   record_version, old_row.lovcol4);
            end if;

            if nvl(old_row.lovcol5, -1) <> nvl(new_row.lovcol5, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL5', new_row.lovcol5, -88888,
                                   record_version, old_row.lovcol5);
            end if;

            if nvl(old_row.lovcol6, -1) <> nvl(new_row.lovcol6, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL6', new_row.lovcol6, -88888,
                                   record_version, old_row.lovcol6);
            end if;

            if nvl(old_row.lovcol7, -1) <> nvl(new_row.lovcol7, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL7', new_row.lovcol7, -88888,
                                   record_version, old_row.lovcol7);
            end if;

            if nvl(old_row.lovcol8, -1) <> nvl(new_row.lovcol8, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL8', new_row.lovcol8, -88888,
                                   record_version, old_row.lovcol8);
            end if;

            if nvl(old_row.lovcol9, -1) <> nvl(new_row.lovcol9, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL9', new_row.lovcol9, -88888,
                                   record_version, old_row.lovcol9);
            end if;

            if nvl(old_row.lovcol10, -1) <> nvl(new_row.lovcol10, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL10', new_row.lovcol10, -88888,
                                   record_version, old_row.lovcol10);
            end if;

            if nvl(old_row.lovcol11, -1) <> nvl(new_row.lovcol11, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL11', new_row.lovcol11, -88888,
                                   record_version, old_row.lovcol11);
            end if;

            if nvl(old_row.lovcol12, -1) <> nvl(new_row.lovcol12, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL12', new_row.lovcol12, -88888,
                                   record_version, old_row.lovcol12);
            end if;

            if nvl(old_row.lovcol13, -1) <> nvl(new_row.lovcol13, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL13', new_row.lovcol13, -88888,
                                   record_version, old_row.lovcol13);
            end if;

            if nvl(old_row.lovcol14, -1) <> nvl(new_row.lovcol14, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL14', new_row.lovcol14, -88888,
                                   record_version, old_row.lovcol14);
            end if;

            if nvl(old_row.lovcol15, -1) <> nvl(new_row.lovcol15, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL15', new_row.lovcol15, -88888,
                                   record_version, old_row.lovcol15);
            end if;

            if nvl(old_row.lovcol16, -1) <> nvl(new_row.lovcol16, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL16', new_row.lovcol16, -88888,
                                   record_version, old_row.lovcol16);
            end if;

            if nvl(old_row.lovcol17, -1) <> nvl(new_row.lovcol17, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL17', new_row.lovcol17, -88888,
                                   record_version, old_row.lovcol17);
            end if;

            if nvl(old_row.lovcol18, -1) <> nvl(new_row.lovcol18, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL18', new_row.lovcol18, -88888,
                                   record_version, old_row.lovcol18);
            end if;

            if nvl(old_row.lovcol19, -1) <> nvl(new_row.lovcol19, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL19', new_row.lovcol19, -88888,
                                   record_version, old_row.lovcol19);
            end if;

            if nvl(old_row.lovcol20, -1) <> nvl(new_row.lovcol20, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL20', new_row.lovcol20, -88888,
                                   record_version, old_row.lovcol20);
            end if;

            if nvl(old_row.lovcol21, -1) <> nvl(new_row.lovcol21, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.refid
                                                                                || ' - LOVCOL21', new_row.lovcol21, -88888,
                                   record_version, old_row.lovcol21);
            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(-88888) + 1;
            if old_row.refid is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.refid
                                                                                || ' - REFID', '[Deleted]', -88888,
                                   record_version);

            end if;

            if old_row.textcol1 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol1
                                                                                || ' - TEXTCOL1', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol1 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol1
                                                                                || ' - SHOWCOL1', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol2 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol2
                                                                                || ' - TEXTCOL2', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol2 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol2
                                                                                || ' - SHOWCOL2', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol3 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol3
                                                                                || ' - TEXTCOL3', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol3 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol3
                                                                                || ' - SHOWCOL3', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol4 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol4
                                                                                || ' - TEXTCOL4', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol4 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol4
                                                                                || ' - SHOWCOL4', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol5 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol5
                                                                                || ' - TEXTCOL5', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol5 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol5
                                                                                || ' - SHOWCOL5', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol6 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol6
                                                                                || ' - TEXTCOL6', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol6 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol6
                                                                                || ' - SHOWCOL6', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol7 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol7
                                                                                || ' - TEXTCOL7', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol7 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol7
                                                                                || ' - SHOWCOL7', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol8 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol8
                                                                                || ' - TEXTCOL8', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol8 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol8
                                                                                || ' - TEXTCOL9', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol9 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol9
                                                                                || ' - TEXTCOL9', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol9 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol9
                                                                                || ' - SHOWCOL9', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol10 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol10
                                                                                || ' - TEXTCOL10', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol10 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol10
                                                                                || ' - SHOWCOL10', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol11 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol11
                                                                                || ' - TEXTCOL11', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol11 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol11
                                                                                || ' - SHOWCOL11', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol12 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol12
                                                                                || ' - TEXTCOL12', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol12 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol12
                                                                                || ' - SHOWCOL12', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol13 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol13
                                                                                || ' - TEXTCOL13', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol13 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol13
                                                                                || ' - SHOWCOL13', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.limit_to_process is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.limit_to_process
                                                                                || ' - LIMIT_TO_PROCESS', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.limit_to_group is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.limit_to_group
                                                                                || ' - LIMIT_TO_GROUP', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol14 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol14
                                                                                || ' - TEXTCOL14', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol14 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol14
                                                                                || ' - SHOWCOL14', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol15 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol15
                                                                                || ' - TEXTCOL15', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol15 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol15
                                                                                || ' - SHOWCOL15', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol16 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol16
                                                                                || ' - TEXTCOL16', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol16 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol16
                                                                                || ' - SHOWCOL16', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol17 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol17
                                                                                || ' - TEXTCOL17', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol17 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol17
                                                                                || ' - SHOWCOL17', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol18 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol18
                                                                                || ' - TEXTCOL18', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol18 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol18
                                                                                || ' - SHOWCOL18', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol19 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol19
                                                                                || ' - TEXTCOL19', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol19 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol19
                                                                                || ' - SHOWCOL19', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol20 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol20
                                                                                || ' - TEXTCOL20', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol20 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol20
                                                                                || ' - SHOWCOL20', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.textcol21 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.textcol21
                                                                                || ' - TEXTCOL21', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol21 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol21
                                                                                || ' - SHOWCOL21', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol1 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol1
                                                                                || ' - SHOWCOL1', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol2 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol2
                                                                                || ' - SHOWCOL2', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol3 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol3
                                                                                || ' - SHOWCOL3', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol4 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol4
                                                                                || ' - SHOWCOL4', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol5 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol5
                                                                                || ' - SHOWCOL5', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol6 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol6
                                                                                || ' - SHOWCOL6', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol7 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol7
                                                                                || ' - SHOWCOL7', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol8 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol8
                                                                                || ' - SHOWCOL8', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol9 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol9
                                                                                || ' - SHOWCOL9', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol10 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol10
                                                                                || ' - SHOWCOL10', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol11 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol11
                                                                                || ' - SHOWCOL11', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol12 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol12
                                                                                || ' - SHOWCOL12', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol13 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol13
                                                                                || ' - SHOWCOL13', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol14 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol14
                                                                                || ' - SHOWCOL14', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol15 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol15
                                                                                || ' - SHOWCOL15', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.showcol16 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.showcol16
                                                                                || ' - SHOWCOL16', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.lovcol17 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lovcol17
                                                                                || ' - LOVCOL17', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.lovcol18 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lovcol18
                                                                                || ' - LOVCOL18', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.lovcol19 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lovcol19
                                                                                || ' - LOVCOL19', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.lovcol20 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lovcol20
                                                                                || ' - LOVCOL20', '[Deleted]', -88888,
                                   record_version);
            end if;

            if old_row.lovcol21 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lovcol21
                                                                                || ' - LOVCOL21', '[Deleted]', -88888,
                                   record_version);
            end if;

        end if; 
      -- Clear temp audit record after moving data into the audit log 
        delete from gom_lv_metadata_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

