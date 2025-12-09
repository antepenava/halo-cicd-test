-- liquibase formatted sql
-- changeset HALODB:1764329144233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_last_modified_date.sql:null:34461768bf560f1d065897f688f620730a8a4821:create

create index halodb.idx_gom_template_parameters_last_modified_date on
    halodb.gom_template_parameters (
        last_modified_date
    );

