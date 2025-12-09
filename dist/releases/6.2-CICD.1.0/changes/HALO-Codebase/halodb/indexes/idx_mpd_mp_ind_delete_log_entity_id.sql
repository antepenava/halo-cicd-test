-- liquibase formatted sql
-- changeset HALODB:1764329223536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_delete_log_entity_id.sql:null:8d25a92eeabe6da328826d0920fddbb531463a7e:create

create index halodb.idx_mpd_mp_ind_delete_log_entity_id on
    halodb.mpd_mp_ind_delete_log (
        entity_id
    );

