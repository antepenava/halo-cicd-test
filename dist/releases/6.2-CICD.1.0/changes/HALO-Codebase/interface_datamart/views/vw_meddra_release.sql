-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980074 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_release.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_release.sql:null:927b09e6dd30e60fea0870aa9fdafa39138bd80a:create

create or replace force editionable view interface_datamart.vw_meddra_release (
    meddra_release_id,
    meddra_version,
    language_code,
    language_name,
    filler1,
    filler2,
    filler3,
    success_load_date,
    comment_release,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_release_id,
        src.meddra_version,
        src.language_code,
        src.language_name,
        src.filler1,
        src.filler2,
        src.filler3,
        src.success_load_date,
        src.comment_release,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_release src;

