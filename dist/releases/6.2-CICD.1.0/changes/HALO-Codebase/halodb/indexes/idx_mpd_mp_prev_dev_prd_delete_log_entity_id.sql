-- liquibase formatted sql
-- changeset HALODB:1764329229329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_delete_log_entity_id.sql:null:04763a210c86f78eac1418fa824190f2b585197b:create

create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_entity_id on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        entity_id
    );

