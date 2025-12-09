-- liquibase formatted sql
-- changeset HALODB:1764329260639 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_sub_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_sub_pk.sql:null:d9293871c668199bc4bb2515fc00db71f688ecf3:create

create unique index halodb.idx_whodd_b_sub_pk on
    halodb.whodd_b_substances (
        whodd_b_substances_id
    );

