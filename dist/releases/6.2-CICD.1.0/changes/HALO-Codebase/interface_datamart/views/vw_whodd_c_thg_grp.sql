-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997314 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_thg_grp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_thg_grp.sql:null:6b8b6a2dda93f6c268969fa29281b3a78f8ad11a:create

create or replace force editionable view interface_datamart.vw_whodd_c_thg_grp (
    whodd_c_thg_grp_id,
    whodd_c_version_id,
    thg_grp_id,
    med_prod_id,
    atc_code,
    create_date,
    off_atc_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_thg_grp_id,
        src.whodd_c_version_id,
        src.thg_grp_id,
        src.med_prod_id,
        src.atc_code,
        src.create_date,
        src.off_atc_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_thg_grp src;

