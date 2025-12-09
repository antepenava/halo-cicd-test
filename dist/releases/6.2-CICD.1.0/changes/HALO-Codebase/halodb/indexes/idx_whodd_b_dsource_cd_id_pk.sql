-- liquibase formatted sql
-- changeset HALODB:1764329256364 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_id_pk.sql:null:c6c8e8d84549fe99a539533960ba0f89576c1495:create

create unique index halodb.idx_whodd_b_dsource_cd_id_pk on
    halodb.whodd_b_dsource_cd (
        whodd_b_dsource_cd_id
    );

