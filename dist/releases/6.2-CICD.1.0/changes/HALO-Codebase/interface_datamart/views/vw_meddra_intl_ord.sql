-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979457 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_intl_ord.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_intl_ord.sql:null:bb6d7fb93a03f203f8f492f456a4f715352f9d1a:create

create or replace force editionable view interface_datamart.vw_meddra_intl_ord (
    meddra_intl_ord_id,
    meddra_version,
    language_code,
    intl_ord_code,
    soc_code,
    comment_intl_ord,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_intl_ord_id,
        src.meddra_version,
        src.language_code,
        src.intl_ord_code,
        src.soc_code,
        src.comment_intl_ord,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_intl_ord src;

