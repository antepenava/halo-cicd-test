-- liquibase formatted sql
-- changeset HALODB:1764329143564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_last_modified_date.sql:null:046701332473d7e1d7db2b2ea33278b1b2a33611:create

create index halodb.idx_gom_study_last_modified_date on
    halodb.gom_study (
        last_modified_date
    );

