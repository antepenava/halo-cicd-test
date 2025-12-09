-- liquibase formatted sql
-- changeset HALODB:1764329885351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dimension_import_failure.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dimension_import_failure.sql:null:abe808d5765595ad3456435f5179d58d611facdc:create

create or replace force editionable view halodb.vw_dimension_import_failure (
    sr_num,
    master_id,
    revision,
    err_code,
    err_msg,
    db_object,
    prod_id,
    event_id,
    err_time,
    entity_id
) as
    select
        src.sr_num,
        src.master_id,
        src.revision,
        src.err_code,
        src.err_msg,
        src.db_object,
        src.prod_id,
        src.event_id,
        src.err_time,
        src.entity_id
    from
        halodb.dimension_import_failure src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

