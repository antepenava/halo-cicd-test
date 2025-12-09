-- liquibase formatted sql
-- changeset HALODB:1764329238236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_delete_log_deleted_timestamp.sql:null:1e405115e58ab1eae1cbdc6807e0e9ae7750145b:create

create index halodb.idx_mpd_sp_link_pi_delete_log_deleted_timestamp on
    halodb.mpd_sp_link_pi_delete_log (
        deleted_timestamp
    );

