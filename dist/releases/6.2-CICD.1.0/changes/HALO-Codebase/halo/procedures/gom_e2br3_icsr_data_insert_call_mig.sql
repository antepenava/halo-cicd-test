-- liquibase formatted sql
-- changeset HALO:1764324927512 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert_call_mig.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert_call_mig.sql:null:c04ddfae2a88be3ce7760e6354052c02f50425a2:create

create or replace procedure halo.gom_e2br3_icsr_data_insert_call_mig (
    p_json_text     clob,
    p_new_master_id in number,
    p_case_status   out clob,
    p_batch_id      in number
) as    
/******************************************************************************************************   
--  File Name            : GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIG.sql   
--  Purpose              : call GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIG procedure with required parameters to handle new insert, update to existing case    
                           and new revision when case is out of workflow . This procedure created as part of HALO 2.3 Release 
--  Input                : JSON text  
 
Change History 
01-JAN-2022				1.0 Initial Version (Praveen Gupta) 
01-JUN-2022				2.0 Various Changes (Praveen Gupta)                             
******************************************************************************************************/
    v_json_text            clob;
    v_errorstring          varchar2(2000);
    v_master_id            number;
    v_batch_id             number;
    v_revision             number;
    v_case_revision_status clob;
    v_case_status          clob;
begin
    v_json_text := p_json_text;
    v_master_id := p_new_master_id;
    v_batch_id := p_batch_id;
    v_case_revision_status := null;
    v_case_status := null;
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace'))); --?? Do we need this 

    gom_e2br3_proc_icsr_json_import_log('INFO', 'GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIG', 'Start import - ' || v_json_text, 'NA');    
     
    
/*******************************************************New record Insert****************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$[*]'
                    columns (
                        case_revisions_json clob format json path '$'
                    )
                )
        ) loop
            v_case_revision_status := null;
            gom_e2br3_proc_icsr_json_import_log('INFO', 'GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIG Inside loop', case_rec.case_revisions_json
            , 'NA');
            execute immediate 'TRUNCATE TABLE GOM_E2BR3_E_MIG_GTT';
            gom_e2br3_icsr_data_insert_mig(
                p_json_text            => case_rec.case_revisions_json,
                p_master_id            => v_master_id,
                p_revision             => v_revision,
                p_case_revision_status => v_case_revision_status,
                p_batch_id             => v_batch_id
            );   
		--v_case_status := v_case_status||CHR(10)||v_case_revision_status; 
        end loop;
    end;  
   
--return parameters 
    p_case_status := v_case_status;
    commit;
exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIG', 'Master ID: '
                                                                                            || p_new_master_id
                                                                                            || '. '
                                                                                            || v_errorstring, 'NA');

end gom_e2br3_icsr_data_insert_call_mig;
/

