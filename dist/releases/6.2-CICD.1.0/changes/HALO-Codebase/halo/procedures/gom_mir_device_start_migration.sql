-- liquibase formatted sql
-- changeset HALO:1764324940550 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_mir_device_start_migration.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_mir_device_start_migration.sql:null:6a362a8fcc52ce4953f598daef809703ae4774ab:create

create or replace procedure halo.gom_mir_device_start_migration
/******************************************************************************************************************
File Name     : GOM_MIR_DEVICE_START_MIGRATION
Purpose       : To import JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text    in clob,
    p_batch_id     in number,
    p_batch_status out clob
) as

    v_json_text    clob;
    v_case_status  clob;
    v_batch_status clob;
    v_master_id    number;
    v_batch_id     number;
    v_errorstring  varchar2(2000);
begin
    v_json_text := p_json_text;
    v_batch_id := p_batch_id;
    v_batch_status := null;
    v_case_status := null;
    gom_e2br3_proc_icsr_json_import_log('INFO',
                                        'GOM_MIR_DEVICE_START_MIGRATION',
                                        'Start import - '
                                        || dbms_lob.substr(p_json_text, 500)
                                        || '...',
                                        v_master_id);

    for case_rec in (
        select
            *
        from
            json_table ( v_json_text, '$.CASE_DATA[*]'
                columns (
                    ichicsr_r3 clob format json path '$.ICHICSR_R3'
                )
            )
    ) loop
        v_case_status := null;
        gom_e2br3_proc_icsr_json_import_log('INFO',
                                            'GOM_MIR_DEVICE_START_MIGRATION',
                                            'Inside Loop - '
                                            || dbms_lob.substr(case_rec.ichicsr_r3, 500)
                                            || '...',
                                            'NA'); 
     --Generating master_id for each case
        select
            gom_process_master_seq.nextval
        into v_master_id
        from
            dual;
	 
	 --Processing each Case in batch
        gom_e2br3_icsr_data_insert_call_migration(
            p_json_text     => case_rec.ichicsr_r3,
            p_new_master_id => v_master_id,
            p_case_status   => v_case_status,
            p_batch_id      => v_batch_id
        );
	--concatenating status of each case in batch
        v_batch_status := v_batch_status
                          || chr(10)
                          || v_case_status;
    end loop;
--Return Parameter  
--p_batch_status:= v_batch_status;
    select
            json_object(
                'batch_id' value batch_id,
                        'batch_details' value json_arrayagg(
                    json_object(
                        'adr_details' value j
                    )
                )
            )
        batch_status
    into p_batch_status
    from
        (
            select
                    json_object(
                        'adr_number' value adr_number,
                                'master_id' value master_id,
                                'revision_details' value json_arrayagg(
                            json_object(
                                'revision' value revision,
                                'import_status' value import_status,
                                'error_message' value error_message,
                                'doc_json' value doc_json
                            )
                        )
                    returning varchar2)
                j,
                    batch_id
            from
                gom_adr_import_log
            where
                batch_id = 1
            group by
                adr_number,
                master_id,
                batch_id
        )
    group by
        batch_id;

    commit;
exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_MIR_DEVICE_START_MIGRATION', v_errorstring, 'NA');
end;
/

