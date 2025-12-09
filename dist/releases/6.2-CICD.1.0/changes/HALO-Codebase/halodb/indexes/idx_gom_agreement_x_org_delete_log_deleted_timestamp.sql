-- liquibase formatted sql
-- changeset HALODB:1764329107905 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_delete_log_deleted_timestamp.sql:null:e25113025f03139acaffa75c34fd748de866a1f1:create

create index halodb.idx_gom_agreement_x_org_delete_log_deleted_timestamp on
    halodb.gom_agreement_x_org_delete_log (
        deleted_timestamp
    );

