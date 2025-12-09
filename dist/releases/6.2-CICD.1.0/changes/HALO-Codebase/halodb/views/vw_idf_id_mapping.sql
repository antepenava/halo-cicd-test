-- liquibase formatted sql
-- changeset HALODB:1764329916080 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idf_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idf_id_mapping.sql:null:f5191ffa43472b2e4dacab8407443240241ebd8f:create

create or replace force editionable view halodb.vw_idf_id_mapping (
    idf_id_mapping_id,
    dddrcode,
    idfcode,
    who_dde_hd,
    loaded_timestamp,
    last_modified_date
) as
    select
        src.idf_id_mapping_id,
        src.dddrcode,
        src.idfcode,
        src.who_dde_hd,
        src.loaded_timestamp,
        src.last_modified_date
    from
        halodb.idf_id_mapping src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

