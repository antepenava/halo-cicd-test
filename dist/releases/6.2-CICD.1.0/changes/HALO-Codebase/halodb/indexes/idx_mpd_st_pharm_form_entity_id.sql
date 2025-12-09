-- liquibase formatted sql
-- changeset HALODB:1764329242092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_entity_id.sql:null:e2d6437f1a7fafa92436c90bfb4279fbb0d753ad:create

create index halodb.idx_mpd_st_pharm_form_entity_id on
    halodb.mpd_st_pharm_form (
        entity_id
    );

