-- liquibase formatted sql
-- changeset HALODB:1764329924804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_config.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_config.sql:null:43a2f84544cfe30be388aca267ff14467f31af48:create

create or replace force editionable view halodb.vw_meddra_smq_config (
    meddra_smq_config_id,
    smq_name,
    comment_smq_config,
    last_modified_date
) as
    select
        src.meddra_smq_config_id,
        src.smq_name,
        src.comment_smq_config,
        src.last_modified_date
    from
        halodb.meddra_smq_config src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

