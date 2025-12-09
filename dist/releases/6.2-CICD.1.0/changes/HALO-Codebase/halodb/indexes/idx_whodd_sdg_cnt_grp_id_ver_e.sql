-- liquibase formatted sql
-- changeset HALODB:1764329284795 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_grp_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_grp_id_ver_e.sql:null:9346c251b88376cd62379341d7e7b476b615d14e:create

create index halodb.idx_whodd_sdg_cnt_grp_id_ver_e on
    halodb.whodd_sdg_content (
        group_id,
        whodd_sdg_version_id,
        entity_id
    );

