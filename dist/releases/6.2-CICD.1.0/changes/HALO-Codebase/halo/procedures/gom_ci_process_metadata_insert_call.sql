-- liquibase formatted sql
-- changeset HALO:1764246462111 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_ci_process_metadata_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_ci_process_metadata_insert_call.sql:null:9faa9897c8ba1797b4d33ecb50f4d5c1064fedb3:create

create or replace procedure halo.gom_ci_process_metadata_insert_call (
    p_json_data clob,
    p_master_id number,
    p_form_id   number
) as
    l_view_dataelement_name varchar2(255);
    l_varchar2_data         varchar2(32767);
begin
    -- clean table first then populate metadata
    delete from gom_master_metadata
    where
        master_id = p_master_id;

    commit;
    halo_db_logger.write_log('CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call', 1,
                             'INFO: PROCESSING JSON for master id: :' || p_master_id);

    for case_rec in (
        select
            *
        from
            json_table ( to_clob(p_json_data), '$[*]'
                columns (
                    l_reason_description clob path '$.REASON_DESCRIPTION',
                    l_dataelement_name varchar2 ( 4000 ) path '$.DATAELEMENT_NAME',
                    l_dataelement_value clob path '$.DATAELEMENT_VALUE',
                    l_confidence_score number path '$.CONFIDENCE_SCORE',
                    l_score_type number path '$.SCORE_TYPE',
                    l_seq1 number path '$.SEQ1',
                    l_seq2 number path '$.SEQ2'
                )
            )
    ) loop

       --l_varchar2_data := DBMS_LOB.SUBSTR(case_rec.L_DATAELEMENT_VALUE, 3990, 1);
       --DBMS_OUTPUT.PUT_LINE(l_varchar2_data);
        begin
            if case_rec.l_dataelement_value is null
               or case_rec.l_dataelement_value = '' then
                halo_db_logger.write_log('CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call ', 2,
                                         'L_DATAELEMENT_VALUE is empty so skip insert'
                                         || p_master_id
                                         || 'For keys: '
                                         || case_rec.l_dataelement_name);

                continue;
            end if;

            select distinct
                ( unique_element_name )
            into l_view_dataelement_name
            from
                view_dataelements
            where
                    columnname = case_rec.l_dataelement_name
                and unique_element_name is not null;

--            SELECT distinct(DATAELEMENT) INTO l_view_dataelement_name
--            FROM GOM_FORM_CONFIGURATION
--            WHERE ICH_FIELD = case_rec.L_DATAELEMENT_NAME AND DATAELEMENT IS NOT NULL AND FORM_ID = p_form_id  ;
        exception
            when others then
                halo_db_logger.write_log('CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call ', 4,
                                         'ERROR: DATAELEMENT_NAME NOT FOUND FOR FORM: '
                                         || case_rec.l_dataelement_name
                                         || p_form_id);

                continue;
        end;

        if l_view_dataelement_name is null
           or l_view_dataelement_name = '' then
            l_view_dataelement_name := case_rec.l_dataelement_name;
            halo_db_logger.write_log('CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call ', 2,
                                     'DATAELEMENT_NAME is empty'
                                     || p_master_id
                                     || 'For keys: '
                                     || case_rec.l_dataelement_name);

        end if;

        begin
            insert into gom_master_metadata (
                id,
                reason_description,
                master_id,
                master_revision,
                dataelement_name,
                dataelement_value,
                confidence_score,
                score_type,
                seq1,
                seq2
            ) values ( gom_master_metadata_seq.nextval,
                       case_rec.l_reason_description,
                       p_master_id,
                       1,
                       l_view_dataelement_name,
                       case_rec.l_dataelement_value,--l_varchar2_data,--DBMS_LOB.SUBSTR(case_rec.L_DATAELEMENT_VALUE,4000,1),
                       case_rec.l_confidence_score,
                       case_rec.l_score_type,
                       case_rec.l_seq1,
                       case_rec.l_seq2 );

            commit;
                -- BEGIN
                --     UPDATE GOM_MASTER_METADATA
                --     SET DATAELEMENT_VALUE = (
                --         CASE
                --             WHEN DATAELEMENT_NAME = 'PATIENT_MEDICAL_HISTORY_MEDDRA_CODE'
                --                  AND MEDDRA_CODING.GET_LLT_CODE(DATAELEMENT_VALUE) IS NOT NULL
                --             THEN TO_CHAR(MEDDRA_CODING.GET_LLT_CODE(DATAELEMENT_VALUE))
                --             ELSE DATAELEMENT_VALUE -- Keep the existing value if the condition is not met or if GET_LLT_CODE returns NULL
                --         END
                --     )
                --     WHERE DATAELEMENT_NAME = 'PATIENT_MEDICAL_HISTORY_MEDDRA_CODE' AND master_id = p_master_id and DATAELEMENT_VALUE = DATAELEMENT_VALUE;
                -- COMMIT;
                --  EXCEPTION
                -- WHEN OTHERS THEN
                --     ROLLBACK;
                --     halo_db_logger.write_log(   'CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call ', 4,  'ERROR: PROCESSING gom_ci_process_metadata_insert_call: ' || p_master_id || SUBSTR(SQLERRM, 1, 1000));
                -- END;
            halo_db_logger.write_log('CI', 'HALO', 'NULL', 'gom_ci_process_metadata_insert_call', 2,
                                     'JSON DATA INSERTED into GOM_MASTER_METADATA. for MASTER_ID:' || p_master_id);

        exception
            when others then
                rollback;
                halo_db_logger.write_log('CI',
                                         'HALO',
                                         'NULL',
                                         'gom_ci_process_metadata_insert_call ',
                                         4,
                                         'ERROR: PROCESSING gom_ci_process_metadata_insert_call: '
                                         || p_master_id
                                         || substr(sqlerrm, 1, 1000)
                                         || 'for key:'
                                         || l_view_dataelement_name);

        end;

    end loop;

exception
    when others then
        --ROLLBACK;
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'NULL',
                                 'gom_ci_process_metadata_insert_call ',
                                 4,
                                 'ERROR: PROCESSING1 gom_ci_process_metadata_insert_call: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
end gom_ci_process_metadata_insert_call;
/

