-- liquibase formatted sql
-- changeset HALODB:1764329107782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_delete_log_deleted_by.sql:null:a37bf03938289327df114ec006246663b3916a60:create

create index halodb.idx_gom_agreement_x_org_delete_log_deleted_by on
    halodb.gom_agreement_x_org_delete_log (
        deleted_by
    );

