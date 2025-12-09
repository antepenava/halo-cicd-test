-- liquibase formatted sql
-- changeset HALODB:1764329107032 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_goe_name_c.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_goe_name_c.sql:null:2d150378d11219b3159ee2cab96e806d4fd1f080:create

create index halodb.idx_goe_name_c on
    halodb.gom_orgentities ( substr(orgentities_name_cleaned, 1, 1500) );

