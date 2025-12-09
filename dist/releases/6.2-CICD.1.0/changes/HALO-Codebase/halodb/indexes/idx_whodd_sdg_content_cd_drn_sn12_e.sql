-- liquibase formatted sql
-- changeset HALODB:1764329284989 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_drn_sn12_e.sql:null:93b0cd45def1f68c2186c716432d2f6033819db2:create

create index halodb.idx_whodd_sdg_content_cd_drn_sn12_e on
    halodb.whodd_sdg_content_cd (
        drug_record_num,
        seq_num1,
        seq_num2,
        entity_id
    );

