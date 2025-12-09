-- liquibase formatted sql
-- changeset HALODB:1764329254097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_whodd_b_old_version_id_e.sql:null:0acf1e9be313e59d82918f6e78b4cceca5bca827:create

create index halodb.idx_whodd_b_atc_classification_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_atc_classification_cd (
        whodd_b_old_version_id,
        entity_id
    );

