-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961956 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_icsr_case_cleanup_list.sql:null:763a2851b3b58d0767c411ea39c6205fd35a992a:create

create or replace force editionable view interface_datamart.vw_gom_icsr_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_gom_icsr_case_cleanup_list src;

