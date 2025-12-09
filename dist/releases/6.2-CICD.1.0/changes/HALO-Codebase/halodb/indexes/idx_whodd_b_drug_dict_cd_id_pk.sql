-- liquibase formatted sql
-- changeset HALODB:1764329255544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_id_pk.sql:null:5ea1be2f55ff954601963f6cd1d365e960882c66:create

create unique index halodb.idx_whodd_b_drug_dict_cd_id_pk on
    halodb.whodd_b_drug_dict_cd (
        whodd_b_drug_dict_cd_id
    );

