-- liquibase formatted sql
-- changeset HALODB:1764329135379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_last_modified_date.sql:null:81b0cc031eb560cd0e0df1501b1e6c2f85f5c746:create

create index halodb.idx_gom_orgentity_x_study_last_modified_date on
    halodb.gom_orgentity_x_study (
        last_modified_date
    );

