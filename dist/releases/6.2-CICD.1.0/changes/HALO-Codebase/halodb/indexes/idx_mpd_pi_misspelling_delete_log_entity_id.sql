-- liquibase formatted sql
-- changeset HALODB:1764329233113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_delete_log_entity_id.sql:null:b5ad6ebdf9303b68e4738ebbd6b39dbeb6e0fc02:create

create index halodb.idx_mpd_pi_misspelling_delete_log_entity_id on
    halodb.mpd_pi_misspelling_delete_log (
        entity_id
    );

