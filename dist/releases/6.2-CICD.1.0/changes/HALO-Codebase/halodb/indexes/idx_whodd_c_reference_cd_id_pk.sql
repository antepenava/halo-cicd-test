-- liquibase formatted sql
-- changeset HALODB:1764329274772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_id_pk.sql:null:d5f9a28d475cdbaf4323eb8d033e3f46b5391a27:create

create unique index halodb.idx_whodd_c_reference_cd_id_pk on
    halodb.whodd_c_reference_cd (
        whodd_c_reference_cd_id
    );

