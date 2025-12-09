-- liquibase formatted sql
-- changeset HALODB:1764329231371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_delete_log_entity_id.sql:null:977f0b447a51baf6a4e83af90c356d29dd95717c:create

create index halodb.idx_mpd_pi_inspecific_term_delete_log_entity_id on
    halodb.mpd_pi_inspecific_term_delete_log (
        entity_id
    );

