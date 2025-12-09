-- liquibase formatted sql
-- changeset HALODB:1764329243840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_name_misspelling_src_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_name_misspelling_src_fk.sql:null:e0645183eeb4ec43d84987bcc618cddad06dcdca:create

create index halodb.idx_mpd_sub_name_misspelling_src_fk on
    halodb.mpd_substance_name_misspelling (
        mpd_st_source_id
    );

