-- liquibase formatted sql
-- changeset HALODB:1764329168887 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idx_gom_dev_distrib_country_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idx_gom_dev_distrib_country_entity_id.sql:null:b73bed6113b392ad640aba1adfcab43c6bc55b6d:create

create index halodb.idx_idx_gom_dev_distrib_country_entity_id on
    halodb.gom_dev_distrib_country (
        entity_id
    );

