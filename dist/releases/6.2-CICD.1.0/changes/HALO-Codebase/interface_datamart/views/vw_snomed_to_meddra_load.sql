-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994753 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_snomed_to_meddra_load.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_snomed_to_meddra_load.sql:null:38b0adad2d1ff4adb1b6bec9771c996a6abef9c5:create

create or replace force editionable view interface_datamart.vw_snomed_to_meddra_load (
    snomed_ct_code,
    snomed_ct_fsn,
    meddra_llt_code,
    meddra_llt_name,
    last_modified_date
) as
    select
        snomed_ct_code,
        snomed_ct_fsn,
        meddra_llt_code,
        meddra_llt_name,
        last_modified_date
    from
        halodb.vw_snomed_to_meddra_load src;

