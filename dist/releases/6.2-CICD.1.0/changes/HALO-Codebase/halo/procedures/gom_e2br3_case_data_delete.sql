-- liquibase formatted sql
-- changeset HALO:1764246478816 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_case_data_delete.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_case_data_delete.sql:null:544971b053b8259beaae8def4d266a8b0b8ab556:create

create or replace procedure halo.gom_e2br3_case_data_delete (
    p_master_id number,
    p_revision  number
) as
   /*Purpose:        This procedure will delete entries from all required tables for coresponding case and version
     Created On:     02-Dec-2021
     Change History
     1.0 Praveen Gupta  Initial Version
     
   */
begin    
    --DELETE FROM GOM_ATTACHMENT  WHERE MASTER_ID=p_MASTER_ID  AND REVISION=p_REVISION;
    delete from gom_process_master_linked_records
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2bfda_b_4_k_20_fda_19_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2bfda_b_4_k_20
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_h_5_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_h_3_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_h
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_f_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k_2_3_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k_7_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k_9_i
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k_4_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k_10_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_g_k
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_10_7_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_10_8_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_7_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_8_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_9_2_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_9_2_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d_9_4_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_d
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_e
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_1_6_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_1_9_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_1_10_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_5_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_4_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c_2_r
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_e2br3_c
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_wf_task_instance
    where
            wf_task_processrecordid = p_master_id
        and process_record_revision = p_revision;

    delete from gom_process_child
    where
            child_id = p_master_id
        and child_revision = p_revision;

    delete from gom_process_master
    where
            master_id = p_master_id
        and revision = p_revision;

end gom_e2br3_case_data_delete;
/

