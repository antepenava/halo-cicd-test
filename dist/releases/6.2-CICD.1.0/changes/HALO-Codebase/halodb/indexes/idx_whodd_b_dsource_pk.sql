-- liquibase formatted sql
-- changeset HALODB:1764329256688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_pk.sql:null:0775579211bf71cb28074802dfe01c7615e77c1a:create

create unique index halodb.idx_whodd_b_dsource_pk on
    halodb.whodd_b_dsource (
        whodd_b_dsource_id
    );

