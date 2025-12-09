-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981112 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_config.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_config.sql:null:1525b2703fc9616472384e9f4ffbaf036043eccc:create

create or replace force editionable view interface_datamart.vw_meddra_smq_config (
    meddra_smq_config_id,
    smq_name,
    comment_smq_config,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_config_id,
        src.smq_name,
        src.comment_smq_config,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_config src;

