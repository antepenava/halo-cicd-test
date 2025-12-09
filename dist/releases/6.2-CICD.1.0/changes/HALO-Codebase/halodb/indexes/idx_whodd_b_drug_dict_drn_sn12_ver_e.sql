-- liquibase formatted sql
-- changeset HALODB:1764329256074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drn_sn12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drn_sn12_ver_e.sql:null:261ef1107c6c307b29fc46714438912d7f827c99:create

create unique index halodb.idx_whodd_b_drug_dict_drn_sn12_ver_e on
    halodb.whodd_b_drug_dict (
        drug_record_number,
        seq_num1,
        seq_num2,
        whodd_b_version_id,
        entity_id
    );

