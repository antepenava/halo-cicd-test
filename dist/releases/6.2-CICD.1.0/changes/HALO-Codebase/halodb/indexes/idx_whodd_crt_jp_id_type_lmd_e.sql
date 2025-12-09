-- liquibase formatted sql
-- changeset HALODB:1764329282627 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_lmd_e.sql:null:54ec84f8c9734791195ad0299020c5b9f142fc3d:create

create index halodb.idx_whodd_crt_jp_id_type_lmd_e on
    halodb.whodd_crt_jp_id_type (
        last_modified_date,
        entity_id
    );

