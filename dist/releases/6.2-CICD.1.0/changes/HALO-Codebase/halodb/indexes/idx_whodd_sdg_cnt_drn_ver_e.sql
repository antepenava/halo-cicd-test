-- liquibase formatted sql
-- changeset HALODB:1764329284645 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_drn_ver_e.sql:null:21e2444610eb8eb9da8fba7f1cf6338666ccd562:create

create index halodb.idx_whodd_sdg_cnt_drn_ver_e on
    halodb.whodd_sdg_content (
        drug_record_num,
        whodd_sdg_version_id,
        entity_id
    );

