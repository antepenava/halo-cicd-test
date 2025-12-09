-- liquibase formatted sql
-- changeset HALODB:1764329256644 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_whodd_b_old_version_id_e.sql:null:e86391ece0212915407ca1828424417a13b63410:create

create index halodb.idx_whodd_b_dsource_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_dsource_cd (
        whodd_b_old_version_id,
        entity_id
    );

