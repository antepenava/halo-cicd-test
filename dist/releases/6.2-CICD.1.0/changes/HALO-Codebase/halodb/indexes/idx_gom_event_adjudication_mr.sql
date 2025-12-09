-- liquibase formatted sql
-- changeset HALODB:1764329129216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_mr.sql:null:bce24a72bee914832196107b17d030dd0560f44c:create

create index halodb.idx_gom_event_adjudication_mr on
    halodb.gom_event_adjudication (
        master_id,
        revision
    );

