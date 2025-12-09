-- liquibase formatted sql
-- changeset HALODB:1764329892701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_argus_icsr_transfer_log_table.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_argus_icsr_transfer_log_table.sql:null:4075bd568460551c8905e9bd3be395d06f3b36e5:create

create or replace force editionable view halodb.vw_gom_e2br3_argus_icsr_transfer_log_table (
    error_timestamp,
    message,
    text,
    entity_id
) as
    select
        src.error_timestamp,
        src.message,
        src.text,
        src.entity_id
    from
        halodb.gom_e2br3_argus_icsr_transfer_log_table src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

