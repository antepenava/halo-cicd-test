-- liquibase formatted sql
-- changeset HALODB:1764329941461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_whodd_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_whodd_data.sql:null:53d9f5a1b0e148c59593f3903a2ca08fc80625c3:create

create or replace force editionable view halodb.vw_temp_whodd_data (
    master_id,
    revision,
    entity_id,
    id,
    whodrug_code,
    whodrug_name,
    whodrug_type,
    whodrug_name_os,
    whodrug_name_cmd,
    whodrug_name_int,
    whodrug_name_nad
) as
    select
        master_id,
        revision,
        entity_id,
        id,
        whodrug_code,
        whodrug_name,
        whodrug_type,
        whodrug_name_os,
        whodrug_name_cmd,
        whodrug_name_int,
        whodrug_name_nad
    from
        halodb.temp_whodd_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');

