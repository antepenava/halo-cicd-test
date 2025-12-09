-- liquibase formatted sql
-- changeset HALODB:1764329128826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_deleted_rowid.sql:null:495dfc5164d057ffa0486ad7489edcce8657e705:create

create index halodb.idx_gom_event_adjudication_delete_log_deleted_rowid on
    halodb.gom_event_adjudication_delete_log (
        deleted_rowid
    );

