-- liquibase formatted sql
-- changeset HALODB:1764329939617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sdb_icsr_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sdb_icsr_data.sql:null:99ba598dc1c387fc086929f5338246940010edf7:create

create or replace force editionable view halodb.vw_sdb_icsr_data (
    sdbstate,
    sdbcasenum,
    processed,
    id,
    process_record_id,
    process_record_revision,
    sdbreporttype,
    safetydate,
    country,
    study
) as
    select
        sdbstate,
        sdbcasenum,
        processed,
        id,
        process_record_id,
        process_record_revision,
        sdbreporttype,
        safetydate,
        country,
        study
    from
        halodb.sdb_icsr_data
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

