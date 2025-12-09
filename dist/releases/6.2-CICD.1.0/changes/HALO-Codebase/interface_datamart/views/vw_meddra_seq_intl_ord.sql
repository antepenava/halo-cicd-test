-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980614 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_intl_ord.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_intl_ord.sql:null:6c2916716d72d0fdf2acbb07000950d3401ceafc:create

create or replace force editionable view interface_datamart.vw_meddra_seq_intl_ord (
    meddra_seq_intl_ord_id,
    meddra_version,
    language_code,
    intl_ord_version_date,
    intl_ord_action_code,
    intl_ord_mod_fld_num,
    intl_ord_code,
    soc_code,
    comment_seq_intl_ord,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_seq_intl_ord_id,
        src.meddra_version,
        src.language_code,
        src.intl_ord_version_date,
        src.intl_ord_action_code,
        src.intl_ord_mod_fld_num,
        src.intl_ord_code,
        src.soc_code,
        src.comment_seq_intl_ord,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_intl_ord src;

