-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953328 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_reaction_field_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_reaction_field_delete_log.sql:null:e0509ed3f0b17bcf21ec29254803ded7a891aa28:create

create or replace force editionable view interface_datamart.vw_adr_reaction_field_delete_log (
    pk,
    adr_reaction_field_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_reaction_field_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_adr_reaction_field_delete_log src;

