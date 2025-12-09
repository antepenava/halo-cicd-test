-- liquibase formatted sql
-- changeset HALODB:1764329257812 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_cas_num_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_cas_num_e.sql:null:384fad48c15223c2e23bdb91f8bf7f6eaeaf8b2b:create

create index halodb.idx_whodd_b_link_korea_cas_cd_cas_num_e on
    halodb.whodd_b_link_korea_cas_cd (
        cas_num,
        entity_id
    );

