-- liquibase formatted sql
-- changeset HALODB:1764329927682 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_dev_ukab_id_num.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_dev_ukab_id_num.sql:null:73f7b6dac213c205e2422d9272bb9267dab8035b:create

create or replace force editionable view halodb.vw_mir_dev_ukab_id_num (
    mir_dev_ukab_id_num_id,
    mir_device_info_id,
    ukab_id_num_value,
    last_modified_date
) as
    select
        src.mir_dev_ukab_id_num_id,
        src.mir_device_info_id,
        src.ukab_id_num_value,
        src.last_modified_date
    from
        halodb.mir_dev_ukab_id_num src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

