-- liquibase formatted sql
-- changeset HALODB:1764329259721 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_id_pk.sql:null:e449b28a2836a4021796978f3f7d371243dc8ad9:create

create unique index halodb.idx_whodd_b_manufacturers_cd_id_pk on
    halodb.whodd_b_manufacturers_cd (
        whodd_b_manufacturers_cd_id
    );

