-- liquibase formatted sql
-- changeset HALODB:1764329145814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_last_modified_date.sql:null:f412d3797f9190d956901cca53a4663900de41f5:create

create index halodb.idx_gom_user_widgets_last_modified_date on
    halodb.gom_user_widgets (
        last_modified_date
    );

