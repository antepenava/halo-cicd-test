-- liquibase formatted sql
-- changeset HALODB:1764329106966 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_goe_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_goe_name.sql:null:268ce0b518684404f1dbb8f5bcc3f47980a8f70e:create

create index halodb.idx_goe_name on
    halodb.gom_orgentities ( substr(orgentities_name, 1, 1500) );

