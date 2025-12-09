-- liquibase formatted sql
-- changeset HALODB:1764329255749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_whodd_b_new_version_id_e.sql:null:24e1d2922a7273a4f527e68f32277119a9f3e50b:create

create index halodb.idx_whodd_b_drug_dict_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_drug_dict_cd (
        whodd_b_new_version_id,
        entity_id
    );

