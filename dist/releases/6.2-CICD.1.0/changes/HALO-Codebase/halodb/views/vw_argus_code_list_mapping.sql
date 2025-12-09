-- liquibase formatted sql
-- changeset HALODB:1764329884972 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_argus_code_list_mapping.sql
-- sqlcl_snapshot src/database/halodb/views/vw_argus_code_list_mapping.sql:null:051aa3d11f220e95252bd9bd628ce8598af93b97:create

create or replace force editionable view halodb.vw_argus_code_list_mapping (
    argus_code_list_id,
    argus_decode_context,
    argus_code,
    argus_display_value
) as
    select
        src.argus_code_list_id,
        src.argus_decode_context,
        src.argus_code,
        src.argus_display_value
    from
        halodb.argus_code_list_mapping src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

