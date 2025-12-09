-- liquibase formatted sql
-- changeset HALODB:1764329255684 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_type_e.sql:null:c92c6f3aa957979baf9a4bb7062ea0e87adb2c28:create

create index halodb.idx_whodd_b_drug_dict_cd_type_e on
    halodb.whodd_b_drug_dict_cd (
        cd_type,
        entity_id
    );

