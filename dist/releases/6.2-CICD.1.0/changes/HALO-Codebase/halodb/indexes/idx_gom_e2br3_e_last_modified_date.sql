-- liquibase formatted sql
-- changeset HALODB:1764329123051 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_last_modified_date.sql:null:f790cba2931bb6b5d7cc1f0a398d75f5f087e7fe:create

create index halodb.idx_gom_e2br3_e_last_modified_date on
    halodb.gom_e2br3_e (
        last_modified_date
    );

