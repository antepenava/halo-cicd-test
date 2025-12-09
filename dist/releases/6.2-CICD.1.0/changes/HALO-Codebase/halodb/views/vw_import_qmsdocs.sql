-- liquibase formatted sql
-- changeset HALODB:1764329916944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_import_qmsdocs.sql
-- sqlcl_snapshot src/database/halodb/views/vw_import_qmsdocs.sql:null:484313f0abfa93bcaf5d9568c04034c023c0b094:create

create or replace force editionable view halodb.vw_import_qmsdocs (
    training_id,
    name,
    version,
    process,
    valid_from,
    owner
) as
    select
        training_id,
        name,
        version,
        process,
        valid_from,
        owner
    from
        halodb.import_qmsdocs src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

