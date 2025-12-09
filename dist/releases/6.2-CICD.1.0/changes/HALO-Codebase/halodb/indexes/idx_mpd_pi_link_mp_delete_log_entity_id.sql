-- liquibase formatted sql
-- changeset HALODB:1764329232512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_delete_log_entity_id.sql:null:dfbf9498211b4ca281d01719e5fca7675c1395bd:create

create index halodb.idx_mpd_pi_link_mp_delete_log_entity_id on
    halodb.mpd_pi_link_mp_delete_log (
        entity_id
    );

