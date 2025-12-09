-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950697 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_json_import_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_json_import_log.sql:null:0108a17bd2456f54262e644cf0ba1e944e4c3b28:create

create or replace force editionable view interface_datamart.vw_adr_json_import_log (
    enterprise_id,
    record_date,
    type,
    module,
    data,
    source_rowid
) as
    select
        src.entertprise_id as enterprise_id,
        src.record_date,
        src.type,
        src.module,
        src.data,
        src.rowid          as source_rowid
    from
        halodb.vw_gom_e2br3_icsr_json_import_log src;

