-- liquibase formatted sql
-- changeset HALODB:1764329143361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_pk.sql:null:35fe54d63c7f98698d15b5dd107513525f8577af:create

create index halodb.idx_gom_study_delete_log_pk on
    halodb.gom_study_delete_log (
        gom_study_id
    );

