-- liquibase formatted sql
-- changeset HALODB:1764329258577 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_version_lmd_e.sql:null:4328e0190bed3ec57ceb26a4462779786b2e501b:create

create index halodb.idx_whodd_b_link_korea_version_lmd_e on
    halodb.whodd_b_link_korea_version (
        last_modified_date,
        entity_id
    );

