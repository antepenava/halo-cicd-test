-- liquibase formatted sql
-- changeset HALODB:1764329147625 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_last_modified_date.sql:null:cf8b086b8cd6217ec781f6cfe4136c267961a354:create

create index halodb.idx_gom_wf_last_modified_date on
    halodb.gom_wf (
        last_modified_date
    );

