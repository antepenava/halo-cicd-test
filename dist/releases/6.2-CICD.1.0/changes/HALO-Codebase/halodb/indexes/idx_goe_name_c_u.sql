-- liquibase formatted sql
-- changeset HALODB:1764329107097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_goe_name_c_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_goe_name_c_u.sql:null:954ffcb8f23ee44273f23e5be0d4b4388fdac9dc:create

create index halodb.idx_goe_name_c_u on
    halodb.gom_orgentities ( upper(substr(orgentities_name_cleaned, 1, 1500)) );

