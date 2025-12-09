-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329970857 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_icsr_case_cleanup_list.sql:null:f84b39bcac3b2fa9c8cb48ecf5f99106142ae6d7:create

create or replace force editionable view interface_datamart.vw_icsr_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_icsr_case_cleanup_list src;

