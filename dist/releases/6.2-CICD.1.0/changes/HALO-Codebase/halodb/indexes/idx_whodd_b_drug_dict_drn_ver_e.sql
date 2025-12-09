-- liquibase formatted sql
-- changeset HALODB:1764329256196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drn_ver_e.sql:null:ef40ef10b6c93e808b235fb21a4778e8d6356a97:create

create index halodb.idx_whodd_b_drug_dict_drn_ver_e on
    halodb.whodd_b_drug_dict (
        drug_record_number,
        whodd_b_version_id,
        entity_id
    );

