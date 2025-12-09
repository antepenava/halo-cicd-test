-- liquibase formatted sql
-- changeset HALODB:1764329103816 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_dev_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_dev_info_entity_id.sql:null:ad8cd7ebfb6789882da1a56a8b78c117c7cd1e9f:create

create index halodb.idx_dev_info_entity_id on
    halodb.gom_e2br3_g_k_device (
        entity_id
    );

