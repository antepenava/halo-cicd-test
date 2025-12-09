-- liquibase formatted sql
-- changeset HALODB:1764329255890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drg_name_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drg_name_u_ver_e.sql:null:8c94ffc0b72233424c5a05c011e61daa6d2a8706:create

create index halodb.idx_whodd_b_drug_dict_drg_name_u_ver_e on
    halodb.whodd_b_drug_dict ( upper(drug_name),
        whodd_b_version_id,
        entity_id
    );

