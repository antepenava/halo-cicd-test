-- liquibase formatted sql
-- changeset HALODB:1764329151345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gssrl_master_id_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gssrl_master_id_revision.sql:null:7ec051802851c14da44efbea955e49f93c9a4ea7:create

create index halodb.idx_gssrl_master_id_revision on
    halodb.gom_schedule_submission_records_log (
        master_id,
        revision
    );

