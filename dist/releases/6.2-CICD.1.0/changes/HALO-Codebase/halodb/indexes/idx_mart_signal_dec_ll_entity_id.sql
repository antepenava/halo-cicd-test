-- liquibase formatted sql
-- changeset HALODB:1764329174860 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_signal_dec_ll_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_signal_dec_ll_entity_id.sql:null:11952f3f6c6f215bc7429438e5a110bce75aaf88:create

create index halodb.idx_mart_signal_dec_ll_entity_id on
    halodb.mart_signal_dec_ll (
        entity_id
    );

