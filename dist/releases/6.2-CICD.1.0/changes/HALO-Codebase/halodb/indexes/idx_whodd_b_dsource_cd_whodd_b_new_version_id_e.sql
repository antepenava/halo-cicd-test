-- liquibase formatted sql
-- changeset HALODB:1764329256590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_whodd_b_new_version_id_e.sql:null:cf348839dece15c875eaabda077ee0a22556a9b8:create

create index halodb.idx_whodd_b_dsource_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_dsource_cd (
        whodd_b_new_version_id,
        entity_id
    );

