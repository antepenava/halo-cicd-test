-- liquibase formatted sql
-- changeset HALODB:1764329263852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_name_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_name_e.sql:null:ffe164267148a95bdcd52f56826dc59f142e8114:create

create index halodb.idx_whodd_c_full_drug_name_e on
    halodb.whodd_c_full (
        drug_name,
        whodd_c_version_id,
        entity_id
    );

