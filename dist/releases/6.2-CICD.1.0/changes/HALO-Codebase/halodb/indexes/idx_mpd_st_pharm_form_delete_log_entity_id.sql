-- liquibase formatted sql
-- changeset HALODB:1764329241993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_delete_log_entity_id.sql:null:d10d3f62eaf5ed1186c1febe00bdd445b99fd8fc:create

create index halodb.idx_mpd_st_pharm_form_delete_log_entity_id on
    halodb.mpd_st_pharm_form_delete_log (
        entity_id
    );

