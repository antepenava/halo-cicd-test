-- liquibase formatted sql
-- changeset HALODB:1764329103881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_dev_info_mre.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_dev_info_mre.sql:null:560e2ff4197f3824c6262a2a6f7849d01db0a893:create

create index halodb.idx_dev_info_mre on
    halodb.gom_e2br3_g_k_device (
        master_id,
        revision,
        entity_id
    );

