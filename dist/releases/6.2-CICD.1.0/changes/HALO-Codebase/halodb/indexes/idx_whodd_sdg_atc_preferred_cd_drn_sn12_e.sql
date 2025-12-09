-- liquibase formatted sql
-- changeset HALODB:1764329283668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_drn_sn12_e.sql:null:e1f60e1ad6e66af133aac41fc0bdc3ebcb5314ff:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_drn_sn12_e on
    halodb.whodd_sdg_atc_preferred_cd (
        drug_record_num,
        seq_num1,
        seq_num2,
        entity_id
    );

