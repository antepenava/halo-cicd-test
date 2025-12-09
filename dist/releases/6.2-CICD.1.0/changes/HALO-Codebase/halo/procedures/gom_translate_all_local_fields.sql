-- liquibase formatted sql
-- changeset HALO:1764324960929 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_translate_all_local_fields.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_translate_all_local_fields.sql:null:43f32c06ec9d88885615f3d9a120576cf311585c:create

create or replace procedure halo.gom_translate_all_local_fields (
    p_master_id      in number,
    p_revision       in number,
    p_local_language in varchar2
) is
------------------------------------------------
-- Purpose:            This automation procedure translates all the local language fields to English 
--					   and updades these in the correspoding columns of the tables and also saves an entry in gom_master_metdata table
-- Input/Output:       p_master_id: The MASTER ID and REVISION of the record  
-- Changes:            1.0, 2024-10-01 Created (AJ)  
--                     2.0, 2024-11-26 HLP-11174 Updated the dynamic sql part to capture errors to avoid the whole translation to fail if a specific column fails.
--                                     Additionally, made the v_update_string part of the dynamic SQL a parameter to avoid risk of injection.                                                                                     
--                                     Remove some info-only logging - added logging in the new exception blocks 
--                     3.0, 2025-02-04 GK - Added more detailed logging and special handling for the GOM_DEV_SIMILAR_INCIDENTS table as it doesn't have an ID column
--                     4.0, 2025-02-05 GK - Added special handling for the GOM_DEV_MFR_INV table as it doesn't have an ID column
--                      
------------------------------------------------
    l_local_val      clob;
    l_translated_val clob;
    v_select_string  varchar2(2000);
    v_update_string  varchar2(2000);
    l_cnt_m          number;
    l_column_name    varchar2(100);
    type loccurtyp is ref cursor;
    v_loc_cur        loccurtyp;
    l_id_cur         number;
    l_id             number;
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
        order by
            del.table_name,
            del.local_column_name
					--and DE.TABLE_NAME = 'GOM_E2BR3_D' and DE.COLUMN_NAME ='D_1'
    ) loop
        begin
            l_column_name := l_trlt.column_name;
            gom_write_log('INFO: GOM_TRANSLATE_ALL_LOCAL_FIELDS processing: '
                          || l_trlt.table_name
                          || '.'
                          || l_trlt.column_name
                          || ' for ' || p_master_id);

            if l_trlt.table_name <> 'GOM_E2BR3_G_K_DEVICE' then
                v_select_string := 'SELECT '
                                   || l_trlt.local_column_name
                                   || ' LOCAL_VAL , '
                                   ||
                    case l_trlt.table_name
                        when 'GOM_DEV_SIMILAR_INCIDENTS' then
                            'GOM_DEV_SIMILAR_INCIDENTS_ID'
                        when 'GOM_DEV_MFR_INV'           then
                            'GOM_DEV_MFR_INV_ID'
                        else
                            'ID'
                    end
                                   || ' FROM '
                                   || l_trlt.table_name
                                   || ' WHERE MASTER_ID = :p_master_id '
                                   || ' AND REVISION = :p_revision ';
			
            --EXECUTE IMMEDIATE v_select_string INTO l_local_val;
                begin
                    open v_loc_cur for v_select_string
                        using p_master_id, p_revision;

                    loop
                        begin
                            fetch v_loc_cur into
                                l_local_val,
                                l_id_cur;
                            l_id := nvl(l_id_cur, -1);
                            if dbms_lob.getlength(l_local_val) > 0 then
                                l_translated_val := gom_translate_js(
                                    inputtext     => l_local_val,
                                    p_source_lang => lower(p_local_language),
                                    p_target_lang => 'en'
                                );

                                v_update_string := 'UPDATE '
                                                   || l_trlt.table_name
                                                   || ' SET '
                                                   || l_trlt.column_name
                                                   || ' = :value WHERE MASTER_ID = '
                                                   || p_master_id
                                                   || ' AND REVISION = '
                                                   || p_revision
                                                   || ' AND '
                                                   ||
                                    case l_trlt.table_name
                                        when 'GOM_DEV_SIMILAR_INCIDENTS' then
                                            'GOM_DEV_SIMILAR_INCIDENTS_ID'
                                        when 'GOM_DEV_MFR_INV'           then
                                            'GOM_DEV_MFR_INV_ID'
                                        else
                                            'ID'
                                    end
                                                   || ' = '
                                                   || l_id;

                                begin
                                    execute immediate v_update_string
                                        using l_translated_val; -- This is important - to avoid injections (the value passed here is entered by end users and not from a controlled codelist);
                                    gom_write_log('INFO: GOM_TRANSLATE_ALL_LOCAL_FIELDS successful to UPDATE case '
                                                  || p_master_id
                                                  || ', table '
                                                  || l_trlt.table_name
                                                  || ', column '
                                                  || l_trlt.column_name
                                                  || ', dataelement '
                                                  || l_trlt.dataelemnt_name
                                                  || '. Used value '
                                                  || l_translated_val
                                                  || ' and update string: ' || v_update_string);

                                exception
                                    when others then
                                        gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to UPDATE case '
                                                      || p_master_id
                                                      || ', table '
                                                      || l_trlt.table_name
                                                      || ', column '
                                                      || l_trlt.column_name
                                                      || ', dataelement '
                                                      || l_trlt.dataelemnt_name
                                                      || '. Error: '
                                                      || sqlerrm
                                                      || ' for value '
                                                      || l_translated_val
                                                      || ' and update string: ' || v_update_string);
                                end;
                            
                            --CHECK IF THE ENTRY FOR THIS REVISION EXISTS FOR THE COLUMN IN METADATA
                                select
                                    count(*)
                                into l_cnt_m
                                from
                                    gom_master_metadata
                                where
                                        master_id = p_master_id
                                    and master_revision = p_revision
                                    and dataelement_name = l_trlt.dataelemnt_name
                                    and score_type = 99
                                    and seq1 = l_id;

                                if l_cnt_m > 0 then
                                    begin
                                        update gom_master_metadata
                                        set
                                            dataelement_value = l_translated_val
                                        where
                                                master_id = p_master_id
                                            and master_revision = p_revision
                                            and dataelement_name = l_trlt.dataelemnt_name
                                            and score_type = 99
                                            and seq1 = l_id;

                                    exception
                                        when others then
                                            gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to update metadata for case '
                                                          || p_master_id
                                                          || ', table '
                                                          || l_trlt.table_name
                                                          || ', column '
                                                          || l_trlt.column_name
                                                          || ', dataelement '
                                                          || l_trlt.dataelemnt_name
                                                          || '. Error: ' || sqlerrm);
                                    end;
                                else
                                    begin
                                        insert into gom_master_metadata (
                                            master_id,
                                            master_revision,
                                            score_type,
                                            dataelement_name,
                                            dataelement_value,
                                            seq1
                                        ) values ( p_master_id,
                                                   p_revision,
                                                   99,
                                                   l_trlt.dataelemnt_name,
                                                   l_translated_val,
                                                   l_id );

                                    exception
                                        when others then
                                            gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to insert into metadata for case '
                                                          || p_master_id
                                                          || ', table '
                                                          || l_trlt.table_name
                                                          || ', column '
                                                          || l_trlt.column_name
                                                          || ', dataelement '
                                                          || l_trlt.dataelemnt_name
                                                          || '. Error: ' || sqlerrm);
                                    end;
                                end if;

                            end if;

                            exit when v_loc_cur%notfound;
                        exception
                            when others then
                                gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to process column inside loop for case '
                                              || p_master_id
                                              || ', table '
                                              || l_trlt.table_name
                                              || ', column '
                                              || l_trlt.column_name
                                              || ', dataelement '
                                              || l_trlt.dataelemnt_name
                                              || '. Error: ' || sqlerrm);
                        end;
                    end loop;

                exception
                    when others then
                        gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to process column outside loop for case '
                                      || p_master_id
                                      || ', table '
                                      || l_trlt.table_name
                                      || ', column '
                                      || l_trlt.column_name
                                      || ', dataelement '
                                      || l_trlt.dataelemnt_name
                                      || '. Error: ' || sqlerrm);
                end;

            else
                v_select_string := 'SELECT '
                                   || l_trlt.local_column_name
                                   || ' LOCAL_VAL , GOM_E2BR3_G_K_DEVICE_ID '
                                   || ' FROM '
                                   || l_trlt.table_name
                                   || ' WHERE MASTER_ID = :p_master_id '
                                   || ' AND REVISION = :p_revision ';
			--EXECUTE IMMEDIATE v_select_string INTO l_local_val;
                begin
                    open v_loc_cur for v_select_string
                        using p_master_id, p_revision;

                    loop
                        begin
                            fetch v_loc_cur into
                                l_local_val,
                                l_id;
                            if dbms_lob.getlength(l_local_val) > 0 then
                                l_translated_val := gom_translate_js(
                                    inputtext     => l_local_val,
                                    p_source_lang => lower(p_local_language),
                                    p_target_lang => 'en'
                                );

                                v_update_string := 'UPDATE '
                                                   || l_trlt.table_name
                                                   || ' SET '
                                                   || l_trlt.column_name
                                                   || ' = : translatedval'
                                                   || ' WHERE MASTER_ID = '
                                                   || p_master_id
                                                   || ' AND REVISION = '
                                                   || p_revision
                                                   || ' AND GOM_E2BR3_G_K_DEVICE_ID = '
                                                   || l_id;

                                begin
                                    execute immediate v_update_string
                                        using l_translated_val; -- using parameter to avoid injections
                                exception
                                    when others then
                                        gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to UPDATE case '
                                                      || p_master_id
                                                      || ' ' || sqlerrm);
                                end;
    				
    				--CHECK IF THE ENTRY FOR THIS REVISION EXISTS FOR THE COLUMN IN METADATA
                                select
                                    count(*)
                                into l_cnt_m
                                from
                                    gom_master_metadata
                                where
                                        master_id = p_master_id
                                    and master_revision = p_revision
                                    and dataelement_name = l_trlt.dataelemnt_name
                                    and score_type = 99
                                    and seq1 = l_id;

                                if l_cnt_m > 0 then
                                    update gom_master_metadata
                                    set
                                        dataelement_value = l_translated_val
                                    where
                                            master_id = p_master_id
                                        and master_revision = p_revision
                                        and dataelement_name = l_trlt.dataelemnt_name
                                        and score_type = 99
                                        and seq1 = l_id;

                                else
                                    insert into gom_master_metadata (
                                        master_id,
                                        master_revision,
                                        score_type,
                                        dataelement_name,
                                        dataelement_value,
                                        seq1
                                    ) values ( p_master_id,
                                               p_revision,
                                               99,
                                               l_trlt.dataelemnt_name,
                                               l_translated_val,
                                               l_id );

                                end if;

                            end if;

                            exit when v_loc_cur%notfound;
                        exception
                            when others then
                                gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to process column for case '
                                              || p_master_id
                                              || ' ' || sqlerrm);
                        end;
                    end loop;

                exception
                    when others then
                        gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to process column for case '
                                      || p_master_id
                                      || ' ' || sqlerrm);
                end;

            end if;

        exception
            when others then
                gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS failed to process column for case '
                              || p_master_id
                              || ' ' || sqlerrm);
        end;
    end loop;

	-- translating E_I_1_1A which does not have _local
    for l_evt in (
        select
            id,
            e_i_1_1a
        from
            gom_e2br3_e
        where
                master_id = p_master_id
            and revision = p_revision
    ) loop
        if dbms_lob.getlength(l_evt.e_i_1_1a) > 0 then
            update gom_e2br3_e
            set
                e_i_1_2 = gom_translate_js(
                    inputtext     => l_evt.e_i_1_1a,
                    p_source_lang => lower(p_local_language),
                    p_target_lang => 'en'
                )
            where
                    master_id = p_master_id
                and revision = p_revision
                and id = l_evt.id;

        end if;
    end loop;
	-- translating Narrative columns for which have local columns in different tables
    for l_ntv in (
        select
            h_5_r_1a_narrative        h_1,
            h_5_r_1a_reporter_comment h_2,
            h_5_r_1a_sender_comment   h_4
        from
            gom_e2br3_h_5_r
        where
                master_id = p_master_id
            and revision = p_revision
    ) loop
        if dbms_lob.getlength(l_ntv.h_1) > 0 then
            update gom_e2br3_h
            set
                h_1 = gom_translate_js(
                    inputtext     => l_ntv.h_1,
                    p_source_lang => lower(p_local_language),
                    p_target_lang => 'en'
                )
            where
                    master_id = p_master_id
                and revision = p_revision;

        end if;

        if dbms_lob.getlength(l_ntv.h_2) > 0 then
            update gom_e2br3_h
            set
                h_2 = gom_translate_js(
                    inputtext     => l_ntv.h_2,
                    p_source_lang => lower(p_local_language),
                    p_target_lang => 'en'
                )
            where
                    master_id = p_master_id
                and revision = p_revision;

        end if;

        if dbms_lob.getlength(l_ntv.h_4) > 0 then
            update gom_e2br3_h
            set
                h_4 = gom_translate_js(
                    inputtext     => l_ntv.h_4,
                    p_source_lang => lower(p_local_language),
                    p_target_lang => 'en'
                )
            where
                    master_id = p_master_id
                and revision = p_revision;

        end if;

    end loop;

exception
    when others then
        gom_write_log('ERROR: GOM_TRANSLATE_ALL_LOCAL_FIELDS unexpected error for: master_id '
                      || p_master_id
                      || ' revision '
                      || p_revision
                      || ' DATAELEMENT_NAME '
                      || l_column_name
                      || ' ' || dbms_utility.format_error_stack);
end gom_translate_all_local_fields;
/

