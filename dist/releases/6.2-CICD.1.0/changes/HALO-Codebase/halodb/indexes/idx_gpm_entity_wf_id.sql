-- liquibase formatted sql
-- changeset HALODB:1764329150023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_entity_wf_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_entity_wf_id.sql:null:814b2ab6ff0b9e741b4ca011827a0c2073077e38:create

create index halodb.idx_gpm_entity_wf_id on
    halodb.gom_process_master (
        entity_id,
        master_wf_id
    );

