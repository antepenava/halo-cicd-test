-- liquibase formatted sql
-- changeset HALODB:1764329255823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_whodd_b_old_version_id_e.sql:null:689bf59617b4f990b17bc75e35df32266a3e0bdb:create

create index halodb.idx_whodd_b_drug_dict_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_drug_dict_cd (
        whodd_b_old_version_id,
        entity_id
    );

