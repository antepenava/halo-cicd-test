-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979927 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_pt_gender_specific.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_pt_gender_specific.sql:null:a8000b2f96b86574945175062da772e17a60e14a:create

create or replace force editionable view interface_datamart.vw_meddra_pt_gender_specific (
    meddra_pt_gender_specific_id,
    pt_code,
    pt_name,
    gender_specific_flag,
    comment_pt_gender_specific,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_pt_gender_specific_id,
        src.pt_code,
        src.pt_name,
        src.gender_specific_flag,
        src.comment_pt_gender_specific,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_pt_gender_specific src;

