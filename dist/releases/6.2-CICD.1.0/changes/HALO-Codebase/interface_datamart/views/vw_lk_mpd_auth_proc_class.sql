-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975614 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_auth_proc_class.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_auth_proc_class.sql:null:345ce28e3aa35afc80e72b27f79469ae5c92c62a:create

create or replace force editionable view interface_datamart.vw_lk_mpd_auth_proc_class (
    auth_proc_class_id,
    auth_proc_class_code,
    auth_proc_class_name,
    auth_proc_class_cap_flag,
    last_modified_date
) as
    select
        src.lk_mpd_auth_proc_class_id       as auth_proc_class_id,
        src.lk_mpd_auth_proc_class_code     as auth_proc_class_code,
        src.lk_mpd_auth_proc_class_name     as auth_proc_class_name,
        src.lk_mpd_auth_proc_class_cap_flag as auth_proc_class_cap_flag,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_auth_proc_class src;

