-- liquibase formatted sql
-- changeset HALODB:1764329129026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_pk.sql:null:cd238fcd06b597c564a131a41ba22f3d0b3fe004:create

create index halodb.idx_gom_event_adjudication_delete_log_pk on
    halodb.gom_event_adjudication_delete_log (
        gom_event_adjudication_id
    );

