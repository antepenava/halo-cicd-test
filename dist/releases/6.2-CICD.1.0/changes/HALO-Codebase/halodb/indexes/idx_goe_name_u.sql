-- liquibase formatted sql
-- changeset HALODB:1764329107165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_goe_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_goe_name_u.sql:null:11056c6dff727cdd7968a20ea3356b1153f49a14:create

create index halodb.idx_goe_name_u on
    halodb.gom_orgentities ( upper(substr(orgentities_name, 1, 1500)) );

