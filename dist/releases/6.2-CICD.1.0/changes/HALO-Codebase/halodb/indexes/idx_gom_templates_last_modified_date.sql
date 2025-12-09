-- liquibase formatted sql
-- changeset HALODB:1764329144728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_last_modified_date.sql:null:e23c3013c56edd070127c5afc97e64af1888c47e:create

create index halodb.idx_gom_templates_last_modified_date on
    halodb.gom_templates (
        last_modified_date
    );

