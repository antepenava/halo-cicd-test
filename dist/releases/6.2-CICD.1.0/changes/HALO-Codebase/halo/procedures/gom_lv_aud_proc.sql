-- liquibase formatted sql
-- changeset HALO:1764324938329 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_lv_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_lv_aud_proc.sql:null:f5fab702725302d5a337b04a37812710865a0592:create

create or replace procedure halo.gom_lv_aud_proc is  
------------------------------------------------ 
-- Purpose:            Writes pending audit records to the shared audit log for GOM_LV 
-- Input/Output:       N/A 
-- Version:            2.0,  
-- Changes:            1.0, 2019-06-10, Created (PSP) 
--                     2.0, 2019-06-23 (PSP) Error for Date 2 audit logging corrected.  
--                     3.0, 2020-04-09 PSP, Logging of createtime removed (this is implicitly logged in the audit log itself) 
--                     4.0, 2022-02-26 PSP, Added extra NUM field (HALO 4.0)   
--                     5.0, 2022-08-04 PSP, Added old value support JIRA-HLP-1904  
--                     6.0, 2023-09-05 JD, Added extra fields NULLIFIED_DATE, ENTITY_SPECIFIC, ENVIROMENT_SPECIFIC, BLOCK_DISTRIBUTION (HLP-6263)
--                     7.0, 2023-10-19 JD, Added context filter for multi-tenancy
--					   8.0, 2024-06-11 HLP-9407 Add 2 charval and 2 numval and language code
--                     9.0, 2024-11-28 HLP-10294 reset the deleting flag

------------------------------------------------  
    old_row        gom_lv_temp_audit%rowtype;
    new_row        gom_lv_temp_audit%rowtype;
    listvaluename  varchar2(500);
    deleting       number := 0;
    record_version number;
    cursor audit_recs is  
     -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record) 
    select distinct
        audit_seq
    from
        gom_lv_temp_audit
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
            gom_lv_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_lv_temp_audit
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
                listid = nvl(old_row.lv_refid, new_row.lv_refid);

        exception
            when others then
                null;
        end;

        if deleting = 0 then -- Updating or inserting   
            record_version := gom_current_record_version(-77777) + 1;
            if nvl(old_row.lv_id, -1) <> nvl(new_row.lv_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_ID', new_row.lv_id, -77777,
                                   record_version, old_row.lv_id);

            end if;

            if nvl(old_row.lv_refname, -1) <> nvl(new_row.lv_refname, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_REFNAME', new_row.lv_refname, -77777,
                                   record_version, old_row.lv_refname);
            end if;

            if nvl(old_row.lv_refid, -1) <> nvl(new_row.lv_refid, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_REFID', new_row.lv_refid, -77777,
                                   record_version, old_row.lv_refid);
            end if;

            if nvl(old_row.lv_numval1, -1) <> nvl(new_row.lv_numval1, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL1', new_row.lv_refid),
                                   new_row.lv_numval1,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval1);
            end if;

            if nvl(old_row.lv_numval2, -1) <> nvl(new_row.lv_numval2, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL2', new_row.lv_refid),
                                   new_row.lv_numval2,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval2);
            end if;

            if nvl(old_row.lv_charval1, -1) <> nvl(new_row.lv_charval1, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL1', new_row.lv_refid),
                                   new_row.lv_charval1,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval1);
            end if;

            if nvl(old_row.lv_charval2, -1) <> nvl(new_row.lv_charval2, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL2', new_row.lv_refid),
                                   new_row.lv_charval2,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval2);
            end if;

            if nvl(old_row.lv_dateval1, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.lv_dateval1, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_DATEVAL1', new_row.lv_refid),
                                   new_row.lv_dateval1,
                                   -77777,
                                   record_version,
                                   old_row.lv_dateval1);
            end if;

            if nvl(old_row.lv_dateval2, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.lv_dateval2, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_DATEVAL2', new_row.lv_refid),
                                   new_row.lv_dateval2,
                                   -77777,
                                   record_version,
                                   old_row.lv_dateval2);
            end if;

            if nvl(old_row.lv_sortorder, -1) <> nvl(new_row.lv_sortorder, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_SORTORDER', new_row.lv_sortorder, -77777,
                                   record_version, old_row.lv_sortorder);
            end if;

            if nvl(old_row.lv_charval3, -1) <> nvl(new_row.lv_charval3, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL3', new_row.lv_refid),
                                   new_row.lv_charval3,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval3);
            end if;

            if nvl(old_row.lv_limit_to_process, -1) <> nvl(new_row.lv_limit_to_process, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_LIMIT_TO_PROCESS', new_row.lv_limit_to_process
                                                                                , -77777,
                                   record_version, old_row.lv_limit_to_process);
            end if;

            if nvl(old_row.lv_limit_to_group, -1) <> nvl(new_row.lv_limit_to_group, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_LIMIT_TO_GROUP', new_row.lv_limit_to_group, -77777
                                                                                ,
                                   record_version, old_row.lv_limit_to_group);
            end if;

            if nvl(old_row.lv_factorylocked, -1) <> nvl(new_row.lv_factorylocked, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - LV_FACTORYLOCKED', new_row.lv_factorylocked, -77777
                                                                                ,
                                   record_version, old_row.lv_factorylocked);
            end if;

            if nvl(old_row.lv_numval3, -1) <> nvl(new_row.lv_numval3, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL3', new_row.lv_refid),
                                   new_row.lv_numval3,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval3);
            end if;

            if nvl(old_row.lv_numval4, -1) <> nvl(new_row.lv_numval4, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL4', new_row.lv_refid),
                                   new_row.lv_numval4,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval4);
            end if;

            if nvl(old_row.lv_numval5, -1) <> nvl(new_row.lv_numval5, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL5', new_row.lv_refid),
                                   new_row.lv_numval5,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval5);
            end if;

            if nvl(old_row.lv_numval6, -1) <> nvl(new_row.lv_numval6, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL6', new_row.lv_refid),
                                   new_row.lv_numval6,
                                   -77777,
                                   record_version,
                                   old_row.lv_numval6);
            end if;

            if nvl(old_row.lv_charval4, -1) <> nvl(new_row.lv_charval4, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL4', new_row.lv_refid),
                                   new_row.lv_charval4,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval4);
            end if;

            if nvl(old_row.lv_charval5, -1) <> nvl(new_row.lv_charval5, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL5', new_row.lv_refid),
                                   new_row.lv_charval5,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval5);
            end if;

            if nvl(old_row.lv_charval6, -1) <> nvl(new_row.lv_charval6, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL6', new_row.lv_refid),
                                   new_row.lv_charval6,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval6);
            end if;

            if nvl(old_row.lv_charval7, -1) <> nvl(new_row.lv_charval7, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL7', new_row.lv_refid),
                                   new_row.lv_charval7,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval7);
            end if;

            if nvl(old_row.lv_charval8, -1) <> nvl(new_row.lv_charval8, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL8', new_row.lv_refid),
                                   new_row.lv_charval8,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval8);
            end if;

            if nvl(old_row.lv_charval9, -1) <> nvl(new_row.lv_charval9, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL9', new_row.lv_refid),
                                   new_row.lv_charval9,
                                   -77777,
                                   record_version,
                                   old_row.lv_charval9);
            end if;

            if nvl(old_row.lv_language_code, -1) <> nvl(new_row.lv_language_code, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || new_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_LANGUAGE_CODE', new_row.lv_refid),
                                   new_row.lv_language_code,
                                   -77777,
                                   record_version,
                                   old_row.lv_language_code);
            end if;

            if nvl(old_row.lv_is_factory, -1) <> nvl(new_row.lv_is_factory, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - '
                                                                                || 'Factory value', new_row.lv_is_factory, -77777,
                                   record_version, old_row.lv_is_factory);
            end if;

            if nvl(old_row.lv_requirement, -1) <> nvl(new_row.lv_requirement, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - '
                                                                                || 'Requirement', new_row.lv_requirement, -77777,
                                   record_version, old_row.lv_requirement);
            end if;

            if nvl(old_row.nullified_date, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.nullified_date, to_date('01-jan-1900'
            , 'dd-mon-yyyy')) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - NULLIFIED_DATE', new_row.nullified_date, -77777
                                                                                ,
                                   record_version, old_row.nullified_date);
            end if;

            if nvl(old_row.entity_specific, -1) <> nvl(new_row.entity_specific, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - ENTITY_SPECIFIC', new_row.entity_specific, -77777
                                                                                ,
                                   record_version, old_row.entity_specific);
            end if;

            if nvl(old_row.enviroment_specific, -1) <> nvl(new_row.enviroment_specific, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - ENVIROMENT_SPECIFIC', new_row.enviroment_specific
                                                                                , -77777,
                                   record_version, old_row.enviroment_specific);
            end if;

            if nvl(old_row.block_distribution, -1) <> nvl(new_row.block_distribution, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || new_row.lv_id
                                                                                || ' - BLOCK_DISTRIBUTION', new_row.block_distribution
                                                                                , -77777,
                                   record_version, old_row.block_distribution);
            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(-77777) + 1;
            if old_row.lv_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_ID', '[Deleted]', -77777,
                                   record_version);

            end if;

            if old_row.lv_refname is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_REFNAME', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_refid is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_REFID', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_numval1 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL1', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_numval2 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL2', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval1 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL1', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval2 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL2', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_dateval1 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LVDATEVAL1', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_dateval2 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_DATEVAL2', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_sortorder is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_SORTORDER', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_charval3 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL3', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_limit_to_process is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_LIMIT_TO_PROCESS', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_limit_to_group is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_LIMIT_TO_GROUP', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_factorylocked is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - LV_FACTORYLOCKED', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_numval3 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL3', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_numval4 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL4', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_numval5 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL5', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_numval6 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_NUMVAL6', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval4 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL4', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval5 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL5', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval6 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL6', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval7 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL7', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval7 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'Factory value', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.lv_charval8 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL8', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_charval9 is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_CHARVAL9', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_language_code is not null then
                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   listvaluename
                                   || ': '
                                   || old_row.lv_id
                                   || ' - '
                                   || gom_get_lv_column_name('LV_LANGUAGE_CODE', old_row.lv_refid),
                                   '[Deleted]',
                                   -77777,
                                   record_version);
            end if;

            if old_row.lv_requirement is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'Requirement', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.nullified_date is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'NULLIFIED_DATE', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.entity_specific is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'ENTITY_SPECIFIC', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.enviroment_specific is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'ENVIROMENT_SPECIFIC', '[Deleted]', -77777,
                                   record_version);
            end if;

            if old_row.block_distribution is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, listvaluename
                                                                                || ': '
                                                                                || old_row.lv_id
                                                                                || ' - '
                                                                                || 'BLOCK_DISTRIBUTION', '[Deleted]', -77777,
                                   record_version);
            end if;

        end if; 
      -- Clear temp audit record after moving data into the audit log 
        delete from gom_lv_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

