-- liquibase formatted sql
-- changeset HALO:1764324979429 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_translate_local_fields.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_translate_local_fields.sql:null:c9b977f8324ae8bb950be3a7edfbaf4c2f4e52b8:create

create or replace procedure halo.gom_translate_local_fields (
    p_wf_task_instance_id in number
) is
------------------------------------------------
-- Purpose:            This automation procedure translates all the local language fields to English 
--					   and updades these in the correspoding columns of the tables and also saves an entry in gom_master_metdata table
-- Input/Output:       l_master_id: The MASTER ID and REVISION of the record  
-- Changes:            1.0, 2024-10-01 Created (AJ)  
------------------------------------------------
    l_master_id           number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision            number := gom_current_prec_revision(l_master_id);
    l_local_language_code varchar2(10) := gom_get_local_language_code(l_master_id);
    l_local_val           clob;
    l_translated_val      clob;
    l_select_string       varchar2(2000);
    l_update_string       varchar2(2000);
    l_cnt_m               number;
    l_column_name         varchar2(100);
begin
    dbms_lob.createtemporary(l_local_val, true);
    dbms_lob.createtemporary(l_translated_val, true);
    for l_trlt in (
        select
            de.table_name         table_name,
            de.column_name        column_name,
            del.local_column_name local_column_name,
            de.dataelemnt_name    dataelemnt_name
        from
            (
                select
                    lv_charval5 table_name,
                    lv_charval6 local_column_name
                from
                    gom_lv
                where
                        lv_refid = 103
                    and nullified_date is null
            ) del,
            (
                select
                    lv_charval5 table_name,
                    lv_charval6 column_name,
                    lv_charval1 dataelemnt_name
                from
                    gom_lv
                where
                        lv_refid = 103
                    and nullified_date is null
            ) de
        where
                del.table_name = de.table_name
            and replace(del.local_column_name, '_LOCAL', '') = de.column_name
            and del.local_column_name like '%_LOCAL'
    ) loop
        l_column_name := l_trlt.column_name;
        l_select_string := 'SELECT '
                           || l_trlt.local_column_name
                           || ' FROM '
                           || l_trlt.table_name
                           || ' WHERE MASTER_ID = '
                           || l_master_id
                           || ' AND REVISION = '
                           || l_revision;

        execute immediate l_select_string
        into l_local_val;
        if dbms_lob.getlength(l_local_val) > 0 then
            l_translated_val := gom_translate_js(
                inputtext     => l_local_val,
                p_source_lang => lower(l_local_language_code),
                p_target_lang => 'en'
            );
        end if;

        l_update_string := 'UPDATE '
                           || l_trlt.table_name
                           || ' SET '
                           || l_trlt.column_name
                           || ' = '
                           || ''''
                           || l_translated_val
                           || ''''
                           || ' WHERE MASTER_ID = '
                           || l_master_id
                           || ' AND REVISION = '
                           || l_revision;

        execute immediate l_update_string;
		--CHECK IF THE ENTRY FOR THIS REVISION EXISTS FOR THE COLUMN IN METADATA
        select
            count(*)
        into l_cnt_m
        from
            gom_master_metadata
        where
                master_id = l_master_id
            and master_revision = l_revision
            and dataelement_name = l_trlt.dataelemnt_name
            and score_type = 99;

        if l_cnt_m > 0 then
            update gom_master_metadata
            set
                dataelement_value = l_translated_val
            where
                    master_id = l_master_id
                and master_revision = l_revision
                and dataelement_name = l_trlt.dataelemnt_name
                and score_type = 99;

        else
            insert into gom_master_metadata (
                master_id,
                master_revision,
                score_type,
                dataelement_name,
                dataelement_value
            ) values ( l_master_id,
                       l_revision,
                       99,
                       l_trlt.dataelemnt_name,
                       l_translated_val );

        end if;

    end loop;
	
	-- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'All local fields translated successfully.',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Local fields translation failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_translate_local_fields;
/

