-- liquibase formatted sql
-- changeset HALODB:1764329134177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_master_id.sql:null:df6af9d027d753e79b1eb12d7dbb26f9f663f1c3:create

create index halodb.idx_gom_orgentities_master_id on
    halodb.gom_orgentities (
        orgentities_id
    );

