-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954878 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_argus_code_list_mapping.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_argus_code_list_mapping.sql:null:e8d4e451864be9845e514a689678d5152c3c28e6:create

create or replace force editionable view interface_datamart.vw_argus_code_list_mapping (
    argus_code_list_id,
    argus_decode_context,
    argus_code,
    argus_display_value,
    source_rowid
) as
    select
        src.argus_code_list_id,
        src.argus_decode_context,
        src.argus_code,
        src.argus_display_value,
        src.rowid as source_rowid
    from
        halodb.vw_argus_code_list_mapping src;

