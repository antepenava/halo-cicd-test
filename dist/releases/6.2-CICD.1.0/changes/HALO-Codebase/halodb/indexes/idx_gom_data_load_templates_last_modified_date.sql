-- liquibase formatted sql
-- changeset HALODB:1764329112829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_last_modified_date.sql:null:14630f82a722a98400d3a2e9ff9f509d2266a6cd:create

create index halodb.idx_gom_data_load_templates_last_modified_date on
    halodb.gom_data_load_templates (
        last_modified_date
    );

