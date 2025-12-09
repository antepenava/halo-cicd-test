-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984799 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_initial_reporter_info.sql:null:06495135aff93a634c005407b3fc6386895ef6f9:create

create or replace force editionable view interface_datamart.vw_mir_initial_reporter_info (
    mir_initial_reporter_info_id,
    mir_reporter_details_id,
    master_id,
    revision,
    initial_reporter_role,
    initial_reporter_role_other,
    hc_fac_report_num,
    created_date,
    allow_contact_flag,
    allow_contact_flag_decode,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_initial_reporter_info_id,
        src.mir_reporter_details_id,
        src.master_id,
        src.revision,
        src.initial_reporter_role,
        src.initial_reporter_role_other,
        src.hc_fac_report_num,
        src.created_date,
        src.allow_contact_flag,
        lk_acf.yesno_type_name as allow_contact_flag_decode,
        src.last_modified_date,
        src.rowid              as source_rowid
    from
        halodb.vw_mir_initial_reporter_info src
        left join halodb.vw_lk_mir_yesno_type         lk_acf on src.allow_contact_flag = lk_acf.yesno_type_id;

