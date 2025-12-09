-- liquibase formatted sql
-- changeset HALODB:1764329245985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_delete_log_entity_id.sql:null:bbbff7a459fc8288e5d1b58cf103fd67a176abdf:create

create index halodb.idx_mpd_substance_name_misspelling_delete_log_entity_id on
    halodb.mpd_substance_name_misspelling_delete_log (
        entity_id
    );

