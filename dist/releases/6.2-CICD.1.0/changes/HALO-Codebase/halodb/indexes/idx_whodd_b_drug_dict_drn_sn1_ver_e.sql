-- liquibase formatted sql
-- changeset HALODB:1764329256135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drn_sn1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drn_sn1_ver_e.sql:null:aacc2792bc57180bf62d6306ea2dba325ffe4f91:create

create index halodb.idx_whodd_b_drug_dict_drn_sn1_ver_e on
    halodb.whodd_b_drug_dict (
        drug_record_number,
        seq_num1,
        whodd_b_version_id,
        entity_id
    );

