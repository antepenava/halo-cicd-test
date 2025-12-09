-- liquibase formatted sql
-- changeset HALODB:1764329260954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_id_pk.sql:null:22eba57d11ae7339cf03280560fd77efd2aa2459:create

create unique index halodb.idx_whodd_b_substances_cd_id_pk on
    halodb.whodd_b_substances_cd (
        whodd_b_substances_cd_id
    );

