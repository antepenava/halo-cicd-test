-- liquibase formatted sql
-- changeset HALODB:1764329261237 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_whodd_b_old_version_id_e.sql:null:ebb93b9475d4210829b66d40cd72d236f66b54ef:create

create index halodb.idx_whodd_b_substances_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_substances_cd (
        whodd_b_old_version_id,
        entity_id
    );

