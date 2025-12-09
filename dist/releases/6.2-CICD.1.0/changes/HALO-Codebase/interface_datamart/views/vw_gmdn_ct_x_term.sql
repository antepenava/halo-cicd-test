-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955853 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_ct_x_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_ct_x_term.sql:null:6ecd0d5456d5ad9dffdf31aeb4ab83e1bc08369b:create

create or replace force editionable view interface_datamart.vw_gmdn_ct_x_term (
    gmdn_ct_x_term_id,
    gmdn_ct_code,
    gmdn_code,
    created_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_ct_x_term_id,
        src.gmdn_ct_code,
        src.gmdn_code,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdn_ct_x_term src;

